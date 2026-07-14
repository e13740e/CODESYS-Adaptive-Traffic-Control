
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_3200_AdaptiveLogic *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_3000_TrafficPlanner *)
(* ============================================================ *)
(* =================================================================
   Functional Block: FB_3200_AdaptiveLogic
   
   PURPOSE:
   Analytical core of the system. Analyzes real-time traffic data
   and generates recommendations for the phase planner to optimize
   the phase cycle.
   
   WHY IT EXISTS (ARCHITECTURAL DECISION):
   This block encapsulates all the mathematics and decision-making logic
   for adaptation. It works as an "advisor", outputting only three simple
   recommendations (skip, extend, terminate). This separates analysis
   from the simpler planning logic, making the system more modular
   and easier to test.
   ================================================================= *)
FUNCTION_BLOCK FB_3200_AdaptiveLogic
VAR_INPUT
    inrefDataContainer			: REFERENCE TO FB_1300_DataContainer;	// Safe reference to the standardized container with intersection state data.
    instConfig					: ST_AdaptiveLogicConfig;				// Structure with all configuration parameters (thresholds, settings, references) for adaptation algorithms.
    ineCurrentStatTrPhase		: E_StaticTrafficPhase;					// Identifier of the currently active static traffic phase.
	inaxPedPhasesFinalCalls		: T_axPedestrianCrossings_BOOL;			// Array of final, aggregated calls for pedestrian phases. Used as an indicator of "demand" in the early green termination algorithm.
    ineGlobalMode				: E_GlobalMode;							// Adaptive logic should only work in normal global automatic mode, being ignored in emergency or manual modes.
	inxStatTrPhaseStart			: BOOL;									// Impulse signaling the start of a new static phase. Used to synchronize and reset internal timers of the block.
	inxActiveStatTrPhaseGreenOn	: BOOL;									// Signal received transitively from FB_StaticTrPhasesManager.
	inaxPedPhasesGreenOn		: T_axPedestrianCrossings_BOOL;			// Actual state (Green/Blinking Green ON) of pedestrian phases.
END_VAR
VAR_OUTPUT
    qxSkipNextStatTrPhase				: BOOL;										// Recommendation flag: "The next scheduled phase should be skipped due to lack of traffic".
    qeNextStatTrPhaseProlongationCoef	: E_StaticTrPhaseGreenExtensionCoefficient;	// Recommendation for the Green extension coefficient for the next phase.
    qxTerminateCurrentTrPhaseGreen		: BOOL;										// Recommendation flag: "The current active green phase should be terminated early, as the flow has exhausted and there is demand in other directions".

	qstPhaseOptimizationDiagnostics		: ST_PhaseOptimizationDiagnostics; 			// Data packet "Traffic Phases Optimization" (Skipping & Extension) for external visualization.
	qstPhaseEarlyTerminationDiagnostics	: ST_PhaseEarlyTerminationDiagnostics;		// Data packet "Early Termination of Traffic Phases" (Green Termination) for external visualization.
END_VAR
VAR
	_eNextStatTrPhase			: E_StaticTrafficPhase;					// Internal variable storing the ID of the next scheduled phase. Serves as a pointer for the skip analysis.
	_xCameraDataValid			: BOOL;									// Internal flag storing the result of full validation of camera data.
    _tonTrafficGapTimer			: TON;									// Timer to fix a "gap" in the traffic flow (Gap-Out).
    _tonMinGreenTimer			: TON;									// Timer for counting the minimum guaranteed green signal time.
    _rtrStatTrPhaseStartTrigger	: R_TRIG;								// Trigger for reliable detection of a one-time event of a new phase starting.
 END_VAR

(* --- Implementation FB_3200_AdaptiveLogic --- *)
															// --- Step 0: Initialize outputs ---
															// Guarantees a safe, passive state of outputs at the beginning of each cycle.
															// Recommendations are generated only under certain conditions, otherwise they must be inactive.
   
qxSkipNextStatTrPhase := FALSE;
qeNextStatTrPhaseProlongationCoef := E_StaticTrPhaseGreenExtensionCoefficient.Standard;
qxTerminateCurrentTrPhaseGreen := FALSE;

															// --- Step 1: Data validation ---
															// Check the reliability of data from the cameras.
															// This check is performed once at the beginning, and its result (_xCameraDataValid)
															// is then used as a "gate" for algorithms that depend on this data.
   
_xCameraDataValid := M10_CameraDataValidation();

															// --- Step 2: Determining the next phase for analysis ---
															// Based on the currently active phase, we determine which phase to analyze in advance.
															// Adaptive decisions (skip, extend) are made in advance, before the actual launch of the next phase.
_eNextStatTrPhase := F_GetNextStaticTrafficPhase(ineCurrentStatTrPhase);

															// --- Step 3: Decision making ---
															// The main adaptation logic is executed only in normal automatic mode.
															// In emergency, manual, or test modes, control should be
															// predictable and not depend on complex algorithms.
IF ineGlobalMode = E_GlobalMode.Normal THEN
															// 3.1. Tactical decision about skipping a phase (based on induction loops).
	qxSkipNextStatTrPhase := M20_SkipNextStatTrPhase();
															// 3.2. Strategic decision about extending a phase (based on camera data).
															// IF _xCameraDataValid: We decide to extend only if we are absolutely sure of the data's reliability.
	   
    IF _xCameraDataValid THEN
		IF qxSkipNextStatTrPhase THEN
			_eNextStatTrPhase := F_GetNextStaticTrafficPhase(_eNextStatTrPhase);
		END_IF
		qeNextStatTrPhaseProlongationCoef := M30_ProlongNextStatTrPhase();		
    END_IF
															// 3.3. Decision about early termination of the CURRENT phase.
    qxTerminateCurrentTrPhaseGreen := M40_EarlyGreenTermination();
END_IF

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M10_CameraDataValidation *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_3000_TrafficPlanner/FB_3200_AdaptiveLogic *)
(* ------------------------------------------------------------ *)
// Performs a two-level check of the reliability of data received from the video analytics system.
METHOD PRIVATE M10_CameraDataValidation : BOOL
VAR
	malrMeasuredRefObjectsWeights	: T_alrTestReferenceObjects_LREAL;	// Local copy of the array of measured weights of reference objects.
    mxCameraSelfTestOK				: BOOL;								// External check result (self-test of the camera system itself).
    meRefObject						: E_ReferenceObject;				// Iterator to iterate through reference objects.
    mxCameraDataValid				: BOOL;								// Internal check result (comparison with references).
END_VAR

(* --- Implementation M10_CameraDataValidation --- *)
															// Step 0: Collect data. We read data DIRECTLY via reference, without the ^ operator.
mxCameraSelfTestOK := inrefDataContainer.qstIntersectionStateDataReport.xCameraSelfTestOK;
malrMeasuredRefObjectsWeights := inrefDataContainer.qstIntersectionStateDataReport.alrReferenceObjectWeights;

															// Level 1: External check. If the camera system itself reports a malfunction, further checks make no sense.
IF NOT mxCameraSelfTestOK THEN
    M10_CameraDataValidation := FALSE;
    RETURN;
END_IF;

															// Level 2: Internal check (calibration by reference objects).
															// This is an additional layer of protection. Even if the cameras believe they are working normally,
															// we run our own independent check to uncover hidden problems (e.g. lighting changes).
mxCameraDataValid := TRUE;
FOR meRefObject := E_ReferenceObject.Nr1 TO E_ReferenceObject.Nr8 DO
    IF ABS(malrMeasuredRefObjectsWeights[meRefObject] - instConfig.alrReferenceObjectReferenceWeights[meRefObject]) > 0.1 THEN
        mxCameraDataValid := FALSE;
        EXIT;												// Optimization: found the first discrepancy - further checking is not needed.
    END_IF;
END_FOR;

qstPhaseOptimizationDiagnostics.xCameraDataValid := mxCameraDataValid;
 
															// Final validation result.
M10_CameraDataValidation := mxCameraDataValid;

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M20_SkipNextStatTrPhase *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_3000_TrafficPlanner/FB_3200_AdaptiveLogic *)
(* ------------------------------------------------------------ *)
// Implements the "Phase Skipping" algorithm. Decides whether the next scheduled phase can be skipped due to the complete lack of traffic.
METHOD PRIVATE M20_SkipNextStatTrPhase : BOOL
VAR
    maexInductionLoopsVehicleOnLanePresent	: T_axTrafficLanes_BOOL;	// Local copy of induction loop states.
	mxNextPhaseFirstLaneHasVehicle			: BOOL;						// Flag of vehicle presence on the first lane of the next phase.
    mxNextPhaseSecondLaneHasVehicle			: BOOL;						// Flag of vehicle presence on the second lane of the next phase.
	meNextPhaseFirstLane					: E_TrafficLane;			// ID of the first lane of the next phase.
    meNextPhaseSecondLane					: E_TrafficLane;			// ID of the second lane of the next phase.
	
	mxPendingPedCallForNextPhase			: BOOL;						// Flag indicating if a pedestrian is waiting for the NEXT phase.
	mePedCrossingIter						: E_PedestrianCrossing;		// Iterator for checking pedestrian calls.
END_VAR

(* --- Implementation M20_SkipNextStatTrPhase --- *)
															// Step 1: Check for pending pedestrian calls that rely on the NEXT phase.
															// WHY: A phase CANNOT be skipped if pedestrians are waiting for it, even if there are no cars.
mxPendingPedCallForNextPhase := FALSE;
FOR mePedCrossingIter := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO
    IF (GVL_PedPhasesStartWindows.gastPedPhaseToStaticTrPhaseBinding[mePedCrossingIter].ePermittingTrPhase = _eNextStatTrPhase) AND 
       (inaxPedPhasesFinalCalls[mePedCrossingIter]) THEN
        mxPendingPedCallForNextPhase := TRUE;
        EXIT;
    END_IF;
END_FOR;

															// Step 2: Get actual data from induction loops. We read data DIRECTLY via reference.
maexInductionLoopsVehicleOnLanePresent := inrefDataContainer.qstIntersectionStateDataReport.axInductiveLoopsCarOnLane;

															// Step 3: Determine which specific lanes belong to the NEXT phase.
															// Using GVL_StaticTrPhasesStructure as a "dictionary" makes the code flexible. If the phase composition changes,
															// only the data in the GVL needs to change, not the logic of this method.
meNextPhaseFirstLane	:= GVL_StaticTrPhasesStructure.gastStaticTrPhases[_eNextStatTrPhase].aeLanes[E_StaticTrPhaseLane.First];
meNextPhaseSecondLane	:= GVL_StaticTrPhasesStructure.gastStaticTrPhases[_eNextStatTrPhase].aeLanes[E_StaticTrPhaseLane.Second];

															// Step 4: Check for the presence of traffic on these specific lanes.
mxNextPhaseFirstLaneHasVehicle	:= maexInductionLoopsVehicleOnLanePresent[meNextPhaseFirstLane];
mxNextPhaseSecondLaneHasVehicle	:= maexInductionLoopsVehicleOnLanePresent[meNextPhaseSecondLane];

															// Step 5: Make the final decision. A phase can be skipped only if there is no traffic on BOTH its lanes AND no pedestrians are waiting.
IF NOT mxNextPhaseFirstLaneHasVehicle AND NOT mxNextPhaseSecondLaneHasVehicle AND NOT mxPendingPedCallForNextPhase THEN
    M20_SkipNextStatTrPhase := TRUE;
ELSE
    M20_SkipNextStatTrPhase := FALSE;
END_IF;

qstPhaseOptimizationDiagnostics.xDecisionSkipNextStaticTrPhase := M20_SkipNextStatTrPhase; 
qstPhaseOptimizationDiagnostics.xNoCarsOnLanesOfNextPhase := NOT mxNextPhaseFirstLaneHasVehicle AND NOT mxNextPhaseSecondLaneHasVehicle;
qstPhaseOptimizationDiagnostics.xNoPendingPedestrianCalls := NOT mxPendingPedCallForNextPhase;

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M30_ProlongNextStatTrPhase *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_3000_TrafficPlanner/FB_3200_AdaptiveLogic *)
(* ------------------------------------------------------------ *)
// Implements the "Phase Extension" algorithm. Analyzes the load of the next phase and
// issues a recommendation regarding the extension coefficient of its green signal.
METHOD PRIVATE M30_ProlongNextStatTrPhase : E_StaticTrPhaseGreenExtensionCoefficient
VAR
    mlrCurrentStatTrPhaseWeight				: LREAL;			// Calculated total "weight" of the queue on the lanes of the NEXT phase.
    mlrCurrentIntersectionWeight			: LREAL;			// Calculated total "weight" of the queues at the ENTIRE intersection.
    mlrNormativeStatTrPhaseWeight			: LREAL;			// Reference (average) "weight" for the NEXT phase, from configuration.
    mlrNormativeIntersectionWeight			: LREAL;			// Reference total "weight" for the ENTIRE intersection, from configuration.
    
	mlrLocalStatTrPhaseLoadCoef 			: LREAL;			// Coefficient showing how much the current phase weight exceeds its own norm.
	
	mlrCurrentPhaseWeightShareFromTotal		: LREAL;
	mlrNormativePhaseWeightShareFromTotal	: LREAL;
    mlrGlobalTrPhaseLoadCoef    			: LREAL;			// Coefficient showing if the congestion on the phase is unique compared to the overall situation at the intersection.
	
    malrLaneQueuesCurrentWeights			: T_alrTrafficLanes_LREAL;	// Local copy of the array of current weights of all lanes.
	
    meTrLane								: E_TrafficLane;	// Iterator to loop through all traffic lanes.
END_VAR

(* --- Implementation M30_ProlongNextStatTrPhase --- *)
															// Step 1: Collect data. We read data DIRECTLY via reference.
malrLaneQueuesCurrentWeights := inrefDataContainer.qstIntersectionStateDataReport.alrTrafficLaneQueueWeights;

															// Calculate the current weight for the NEXT phase we are analyzing.
mlrCurrentStatTrPhaseWeight :=
	malrLaneQueuesCurrentWeights[GVL_StaticTrPhasesStructure.gastStaticTrPhases[_eNextStatTrPhase].aeLanes[E_StaticTrPhaseLane.First]] +
    malrLaneQueuesCurrentWeights[GVL_StaticTrPhasesStructure.gastStaticTrPhases[_eNextStatTrPhase].aeLanes[E_StaticTrPhaseLane.Second]];
															// Calculate the total current weight at the entire intersection.
mlrCurrentIntersectionWeight := 0;
FOR meTrLane := E_TrafficLane.Nr1 TO E_TrafficLane.Nr10 DO
    mlrCurrentIntersectionWeight := mlrCurrentIntersectionWeight + malrLaneQueuesCurrentWeights[meTrLane];
END_FOR;

															// Obtain the normative (reference) values of "weight" from the configuration.
mlrNormativeStatTrPhaseWeight	:= instConfig.stNormativeWeights.alrNormativeWeightsStaticTrPhases[_eNextStatTrPhase];
mlrNormativeIntersectionWeight	:= instConfig.stNormativeWeights.lrNormativeIntersectionWeight;

															// "Protection mechanism". Prevents division by zero if config parameters are not set or current traffic is zero.
IF mlrNormativeStatTrPhaseWeight = 0 OR mlrNormativeIntersectionWeight = 0 OR mlrCurrentIntersectionWeight = 0 THEN
    M30_ProlongNextStatTrPhase := E_StaticTrPhaseGreenExtensionCoefficient.Standard;
    RETURN;
END_IF;

															// Step 2: Calculate key load coefficients (according to documentation)
mlrLocalStatTrPhaseLoadCoef  := mlrCurrentStatTrPhaseWeight / mlrNormativeStatTrPhaseWeight;

mlrCurrentPhaseWeightShareFromTotal := mlrCurrentStatTrPhaseWeight / mlrCurrentIntersectionWeight;
mlrNormativePhaseWeightShareFromTotal := mlrNormativeStatTrPhaseWeight / mlrNormativeIntersectionWeight;

mlrGlobalTrPhaseLoadCoef := mlrCurrentPhaseWeightShareFromTotal / mlrNormativePhaseWeightShareFromTotal;

															// Step 3: Decision-making matrix (according to documentation)
															// Using IF...ELSIF...: Implements a two-level analysis. First, check if there is a local traffic jam.
															// Then - whether this jam is a priority against the background of the general situation.
IF mlrLocalStatTrPhaseLoadCoef < instConfig.arGreenExtensionThresholdCoefficients[E_StaticTrPhaseLoadThreshold.Basic] THEN	
    M30_ProlongNextStatTrPhase := E_StaticTrPhaseGreenExtensionCoefficient.Standard; 			// No significant local congestion. Extension is not needed.
	
ELSIF mlrGlobalTrPhaseLoadCoef < instConfig.arGreenExtensionThresholdCoefficients[E_StaticTrPhaseLoadThreshold.Basic] THEN	
    M30_ProlongNextStatTrPhase := E_StaticTrPhaseGreenExtensionCoefficient.Standard;			// There is a local jam, but it is not unique (general overload).
																								// Extending one phase in such a situation will only worsen the situation on other, equally loaded directions.
ELSE
															// Congestion is both locally significant and globally priority. Determine the degree.
    IF 	mlrLocalStatTrPhaseLoadCoef >= instConfig.arGreenExtensionThresholdCoefficients[E_StaticTrPhaseLoadThreshold.Maximum] AND
		mlrGlobalTrPhaseLoadCoef >= instConfig.arGreenExtensionThresholdCoefficients[E_StaticTrPhaseLoadThreshold.Maximum] THEN
															// Both the local problem and its global uniqueness are critical. Grant maximum time.
        M30_ProlongNextStatTrPhase := E_StaticTrPhaseGreenExtensionCoefficient.Maximum; 		// -> 5/3
    ELSE
															// Congestion is significant but has not reached the critical level for both indicators. Grant extended time.
        M30_ProlongNextStatTrPhase := E_StaticTrPhaseGreenExtensionCoefficient.Extended; 		// -> 4/3
    END_IF;
END_IF;

															// Pass metrics to the block's structure variables to output them for visualization.
qstPhaseOptimizationDiagnostics.eDecisionExtensionCoeffNextStaticTrPhase	:= M30_ProlongNextStatTrPhase; 
qstPhaseOptimizationDiagnostics.lrLocalLoadCoeffStaticTrPhase				:= mlrLocalStatTrPhaseLoadCoef;
qstPhaseOptimizationDiagnostics.lrGlobalLoadCoeffStaticTrPhase				:= mlrGlobalTrPhaseLoadCoef;
qstPhaseOptimizationDiagnostics.xDecisionExtendNextStaticTrPhase			:= M30_ProlongNextStatTrPhase <> E_StaticTrPhaseGreenExtensionCoefficient.Standard;

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M40_EarlyGreenTermination *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_3000_TrafficPlanner/FB_3200_AdaptiveLogic *)
(* ------------------------------------------------------------ *)
// Implements the "Green-Termination" algorithm. Decides whether the current green phase can be terminated early.
// This allows returning unused time to the overall cycle to transfer it to other waiting directions.
METHOD PRIVATE  M40_EarlyGreenTermination : BOOL
VAR	
	mxTrafficGapTimeEnded					: BOOL;				// Flag that becomes TRUE when the "flow gap" condition is met.
	mxMinGreenTimeEnded						: BOOL;				// Flag that becomes TRUE when the minimum guaranteed green time expires.
	mxPedPhaseCallActive					: BOOL;				// Flag that becomes TRUE if there is a demand for service from pedestrians.
	
	mxTransportDemandActive					: BOOL;				// Flag that becomes TRUE if there is a demand for service from transport on other lanes.
	mxAnyServiceDemandActive				: BOOL;				// Flag that becomes TRUE if there is ANY demand for service (pedestrians OR transport).
	mxDependentPedPhaseActive 				: BOOL; 			// Flag that becomes TRUE if a dependent pedestrian phase is currently active.
	
	maxInductionLoopsVehicleOnLanePresent	: T_axTrafficLanes_BOOL;	// Local copy of the array of induction loop states.
	mxCurrentPhaseLanesHasVehicle			: BOOL;						// Generalized flag indicating the presence of a car on at least one of the lanes of the current phase.
	
	mePedCrossing							: E_PedestrianCrossing;		// Iterator to loop through pedestrian crossings.
	
	meCurrentLaneFirst						: E_TrafficLane;	// First lane of the current active phase.
	meCurrentLaneSecond						: E_TrafficLane;	// Second lane of the current active phase.
	meLaneIter								: E_TrafficLane;	// Iterator to loop through all traffic lanes.
END_VAR

(* --- Implementation M40_EarlyGreenTermination --- *)
_rtrStatTrPhaseStartTrigger(CLK := inxStatTrPhaseStart);	// Reset timers at the beginning of each new phase. This ensures that the countdown of the minimum time and the flow gap time starts from zero for each phase.
IF _rtrStatTrPhaseStartTrigger.Q THEN
    _tonMinGreenTimer(IN := FALSE);
    _tonTrafficGapTimer(IN := FALSE);
END_IF;
															// --- Condition 1: Checking the minimum guaranteed green time ---
_tonMinGreenTimer(IN:=inxActiveStatTrPhaseGreenOn, PT:= instConfig.tMinTrPhaseGreenTime);
mxMinGreenTimeEnded := _tonMinGreenTimer.Q;
															// --- Condition 2: Checking for a gap in the traffic flow (Gap-Out) ---
maxInductionLoopsVehicleOnLanePresent :=  inrefDataContainer.qstIntersectionStateDataReport.axInductiveLoopsCarOnLane;

																// Determine if there is traffic on the lanes belonging to the CURRENT active phase.
mxCurrentPhaseLanesHasVehicle :=
maxInductionLoopsVehicleOnLanePresent[GVL_StaticTrPhasesStructure.gastStaticTrPhases[ineCurrentStatTrPhase].aeLanes[E_StaticTrPhaseLane.First]] OR
maxInductionLoopsVehicleOnLanePresent[GVL_StaticTrPhasesStructure.gastStaticTrPhases[ineCurrentStatTrPhase].aeLanes[E_StaticTrPhaseLane.Second]];

																// The timer starts only when there is NO traffic on the lanes.					  
_tonTrafficGapTimer( IN:= NOT mxCurrentPhaseLanesHasVehicle, PT:= instConfig.tTrPhaseFlowGapTime);
mxTrafficGapTimeEnded := _tonTrafficGapTimer.Q;

															// --- Condition 3: Checking for the presence of service demand (Demand) ---
															// WHY: Terminating a phase early makes sense only when there are other waiting traffic participants.
															
															// 3.1 Check for demand from pedestrians.
FOR mePedCrossing := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO
    IF inaxPedPhasesFinalCalls[mePedCrossing] THEN
        mxPedPhaseCallActive := TRUE;
        EXIT; 												// Optimization: found at least one request - exit the loop.
    END_IF;
END_FOR;

															// 3.2 Check for demand from transport on OTHER lanes.
															// Get the lanes of the current active phase to exclude them from the check.
meCurrentLaneFirst  := GVL_StaticTrPhasesStructure.gastStaticTrPhases[ineCurrentStatTrPhase].aeLanes[E_StaticTrPhaseLane.First];
meCurrentLaneSecond := GVL_StaticTrPhasesStructure.gastStaticTrPhases[ineCurrentStatTrPhase].aeLanes[E_StaticTrPhaseLane.Second];

FOR meLaneIter := E_TrafficLane.Nr1 TO E_TrafficLane.Nr10 DO
															
    IF   maxInductionLoopsVehicleOnLanePresent[meLaneIter] AND // If there is a vehicle on the lane AND this lane does NOT belong to the current phase
		(meLaneIter <> meCurrentLaneFirst) AND
		(meLaneIter <> meCurrentLaneSecond) THEN
       		mxTransportDemandActive := TRUE;
        	EXIT;												// Optimization: found at least one waiting car - exit the loop.
    END_IF;
END_FOR;

															// 3.3 Aggregate overall demand (Pedestrians OR Transport)
mxAnyServiceDemandActive := mxPedPhaseCallActive OR mxTransportDemandActive;

															// --- Condition 4: Checking for active dependent pedestrian phases ---
															// WHY: We cannot terminate the current traffic phase early if its associated pedestrian phase is still running (Green or Blinking Green).
FOR mePedCrossing := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO
    IF inaxPedPhasesGreenOn[mePedCrossing] AND 
       (GVL_PedPhasesStartWindows.gastPedPhaseToStaticTrPhaseBinding[mePedCrossing].ePermittingTrPhase = ineCurrentStatTrPhase) THEN
        mxDependentPedPhaseActive := TRUE;
        EXIT;												// Optimization: found at least one active dependent phase - exit the loop.
    END_IF;
END_FOR;
															// Final decision. A recommendation for early termination is issued only if ALL conditions are met.
M40_EarlyGreenTermination := mxMinGreenTimeEnded AND mxTrafficGapTimeEnded AND mxAnyServiceDemandActive AND NOT mxDependentPedPhaseActive;



															// 1. Reset at the beginning of each new phase
IF _rtrStatTrPhaseStartTrigger.Q THEN
    qstPhaseEarlyTerminationDiagnostics.eHMI_EarlyTerminationDecision := E_HMI_CurrentTrPhaseEarlyTerminationDecision.Waiting;
END_IF;

															// 2. Logic of transitions between states
CASE qstPhaseEarlyTerminationDiagnostics.eHMI_EarlyTerminationDecision OF

    E_HMI_CurrentTrPhaseEarlyTerminationDecision.Waiting:
		qstPhaseEarlyTerminationDiagnostics.dwHmiEarlyTerminationColor := GVL_ColorPalette.gdwWhite; // Gray
															// State 0: Wait for actual start of green light
        IF inxActiveStatTrPhaseGreenOn THEN
            qstPhaseEarlyTerminationDiagnostics.eHMI_EarlyTerminationDecision := E_HMI_CurrentTrPhaseEarlyTerminationDecision.MinTimeProcessing;
        END_IF;

    E_HMI_CurrentTrPhaseEarlyTerminationDecision.MinTimeProcessing:
	
		qstPhaseEarlyTerminationDiagnostics.dwHmiEarlyTerminationColor := GVL_ColorPalette.gdwBlue; // Blue
															// State 1: Wait for minimum green to end
        IF mxMinGreenTimeEnded THEN
            qstPhaseEarlyTerminationDiagnostics.eHMI_EarlyTerminationDecision := E_HMI_CurrentTrPhaseEarlyTerminationDecision.FlowMonitoring;
        END_IF;

    E_HMI_CurrentTrPhaseEarlyTerminationDecision.FlowMonitoring:
		qstPhaseEarlyTerminationDiagnostics.dwHmiEarlyTerminationColor := GVL_ColorPalette.gdwYellow; // Yellow
															// State 1: Min time passed. Wait for flow gap (cars disappear)
        IF NOT mxCurrentPhaseLanesHasVehicle THEN
            qstPhaseEarlyTerminationDiagnostics.eHMI_EarlyTerminationDecision := E_HMI_CurrentTrPhaseEarlyTerminationDecision.GapTimeCountdown;
        END_IF;

    E_HMI_CurrentTrPhaseEarlyTerminationDecision.GapTimeCountdown:
		qstPhaseEarlyTerminationDiagnostics.dwHmiEarlyTerminationColor := GVL_ColorPalette.gdwOrange; // Orange
		
															// State 2: No cars, gap timer started
        IF M40_EarlyGreenTermination THEN
															// Condition met (Gap time out + there is demand) -> Transition to final
            qstPhaseEarlyTerminationDiagnostics.eHMI_EarlyTerminationDecision := E_HMI_CurrentTrPhaseEarlyTerminationDecision.EarlyTerminationApproved;
            
        ELSIF mxCurrentPhaseLanesHasVehicle THEN
															// ATTENTION: Car drove onto the loop AGAIN BEFORE the gap time ran out!
															// The gap timer reset, so we move the state machine one step back
            qstPhaseEarlyTerminationDiagnostics.eHMI_EarlyTerminationDecision := E_HMI_CurrentTrPhaseEarlyTerminationDecision.FlowMonitoring;
        END_IF;

    E_HMI_CurrentTrPhaseEarlyTerminationDecision.EarlyTerminationApproved:
		qstPhaseEarlyTerminationDiagnostics.dwHmiEarlyTerminationColor := GVL_ColorPalette.gdwRed; // Red
															// State 3: Final. 
															// Do nothing, the state just "hangs" on the screen.
															// We will be brought out of this state only by a reset (start of a new phase) in the IF block above.
        ;        
END_CASE;

															// Pass metrics to the block's structure variables to output them for visualization
qstPhaseEarlyTerminationDiagnostics.xDecisionTerminateCurrentGreenPhase	:=	M40_EarlyGreenTermination;
qstPhaseEarlyTerminationDiagnostics.xConditionMinGreenTimeElapsed		:=	mxMinGreenTimeEnded;
qstPhaseEarlyTerminationDiagnostics.xConditionFlowGapTimeElapsed		:=	mxTrafficGapTimeEnded;
qstPhaseEarlyTerminationDiagnostics.xConditionPedPhaseCallActive		:=	mxPedPhaseCallActive;