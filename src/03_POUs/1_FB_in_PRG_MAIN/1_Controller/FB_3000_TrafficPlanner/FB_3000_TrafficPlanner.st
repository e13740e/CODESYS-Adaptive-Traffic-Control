
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_3000_TrafficPlanner *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_3000_TrafficPlanner *)
(* ============================================================ *)
(* ====================================================================== 
   Functional Block: FB_3000_TrafficPlanner
   
   PURPOSE:
   The central decision-making unit ("brain") of the system. Aggregates
   all types of requests, calls analytical modules, and (in the future)
   forms the final working plan for the phase cycle.
   
   WHY IT EXISTS (ARCHITECTURAL DECISION):
   This block implements the second stage of the "Input -> Process -> Output"
   architecture, namely "Process". It separates the complex logic of analysis and
   planning from low-level data collection tasks (FB_DataProvider)
   and command execution (FB_CommandExecutor), making the architecture
   modular and clean.
 ====================================================================== *)
FUNCTION_BLOCK FB_3000_TrafficPlanner

VAR_INPUT	
	inxSystemOn 					: BOOL;								// Command to start the normal operating cycle (F1->F2->F3->F4).
	ineGlobalMode					: E_GlobalMode;						// Current global mode, determined by the mode arbiter.		
	inrefDataContainer				: REFERENCE TO FB_1300_DataContainer;	// Safe reference to the container with all intersection state data.							
	inaxAutoRequestActivated		: T_axPedestrianCrossings_BOOL;			// Aggregated request flag from the automation system (schedule OR dispatcher).
	inaxPedBtnGroupsGeneralRequests	: T_axPedestrianCrossings_BOOL;			// Array storing aggregated requests received from button groups.
	inaxImpResetLatchedPedRequests	: T_axPedestrianCrossings_BOOL;			// Impulse command to reset the latched request from a button.
	inxTick_1Hz500ms				: BOOL;								// Centralized 1 Hz clock signal for button indication.
	inxImpStatTrPhaseFinished		: BOOL;							 	// Signal received transitively from FB_StaticTrPhasesManager.
	inxActiveStatTrPhaseGreenOn		: BOOL;								// Signal received transitively from FB_StaticTrPhasesManager.
	intodCurrentLocalTime			: TOD;								// Current local system time for display.
	inaxPedPhasesGreenOn			: T_axPedestrianCrossings_BOOL;		// Actual state (Green/Blinking Green ON) of pedestrian phases.
END_VAR
VAR_OUTPUT
																				(* --- Commands for FB_CommandExecutor --- *)
	qeCmdActiveStatTrPhase				: E_StaticTrafficPhase;			// Command specifying which static phase should be active. For managers.
	qxImpCmdStatTrPhaseStart			: BOOL;							// Impulse command to start a new static phase. For managers.
	qxImpAllStatTrPhasesFinished		: BOOL; 						// Signals the end of a full cycle of static traffic phases.
	
	qeNextStatTrPhaseProlongationCoef	: E_StaticTrPhaseGreenExtensionCoefficient;	// Recommendation for the Green extension coefficient for the next phase.
	qxTerminateCurrentStatTrPhaseGreen	: BOOL;							// Recommendation flag: "The current active green phase should be terminated early".

																				(* --- Outputs for controlling pedestrian logic --- *)
	qaxPedPhasesFinalCalls				: T_axPedestrianCrossings_BOOL;	// Final, aggregated call flag for each crossing.

	qstAdaptiveDiagnostics				: ST_AdaptiveDiagnostics;
	
	qePlannedNextStatTrPhase			: E_StaticTrafficPhase;			// Output for the Adaptive Phases Manager.
END_VAR
VAR
    																					(* --- Internal decision-making blocks --- *)
    _fbAdaptiveLogic					: FB_3200_AdaptiveLogic;				// Instance of the system's analytical core.
    _fbPedPhasesCallsRequestsAggregator	: FB_3100_PedPhaseRequestsAggregator;	// Instance of the block aggregating requests into a final call.
    _afbPedBtnGroup						: T_afbPedestrianButtonGroups_FB;		// Array of instances, each managing the logic of one button group.

																				(* --- Intermediate variables for communication between internal blocks --- *)
    _axBtnGeneralRequests			: T_axPedestrianCrossings_BOOL;		// Array storing aggregated requests received from button groups.
    _axPedPhasesFinalCalls			: T_axPedestrianCrossings_BOOL;		// Array storing final, combined calls (buttons + automation).
	_axiResetLatchedPedRequests		: T_axPedestrianCrossings_BOOL;		// Array of impulses to reset latched requests.
    _stAdaptiveLogicConfig      	: ST_AdaptiveLogicConfig;			// Local instance of the structure with adaptive logic settings.
													   
	_ePlannerCurrentState			: E_StaticTrPhaseManagerState := E_StaticTrPhaseManagerState.Off; // State machine variable.
	_eCurrentActiveStatTrPhase		: E_StaticTrafficPhase := E_StaticTrafficPhase.F1;
	_eNextCandidateStatTrPhase		: E_StaticTrafficPhase;
	
    _tonPostEmergencyClearanceTimer		: TON;							// Timer for implementing a safe "all red" pause after exiting an emergency.
	_rtrStartTrigger					: R_TRIG;						// Trigger for reliable detection of the start command.
	_ePedCrossingIter					: E_PedestrianCrossing;			// Iterator for pedestrian crossings.
	_uliMyConfigVersion					: ULINT := 1;

	_rtrDecisionTerminateCurrentTrPhaseGreen : R_TRIG;
	
	 _ftrGreenEnd 							: F_TRIG;					// Detects the end of green.
    _ePlannedNextStatTrPhase				: E_StaticTrafficPhase;		// Stores the decision for the future.
	_xImpStatTrPhaseStart_ForInternalNet	: BOOL; 					// Stores the start impulse from the previous cycle for M30.
END_VAR

(* --- Implementation FB_3000_TrafficPlanner --- *)
_xImpStatTrPhaseStart_ForInternalNet := qxImpCmdStatTrPhaseStart;

qxImpAllStatTrPhasesFinished	:= FALSE;
qxImpCmdStatTrPhaseStart		:= FALSE;

								(* Sequential call of internal modules.
								   Breaking logic into separate methods improves readability and
								   structures the code into a clear step-by-step algorithm. *)
   
M10_InitAdaptiveLogic();		// Step 1: Initialize the configuration (temporary solution).
M20_UpdatePedPhasesCalls();		// Step 3: Aggregate requests from buttons and automation into a final call.
M30_CallAdaptiveLogic();		// Step 4: Run the analytical core, passing all necessary data to it.
M40_UpdateStatTrPhasesPlan();	// Step 5: Update the static traffic phases operating plan.

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M10_InitAdaptiveLogic *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_3000_TrafficPlanner/FB_3000_TrafficPlanner *)
(* ------------------------------------------------------------ *)
// Method for recalculating and initializing the local configuration structure based on global settings.
METHOD PRIVATE M10_InitAdaptiveLogic
VAR
	meTrLaneIter				: E_TrafficLane;
	meStatTrPhaseLanesIter		: E_StaticTrPhaseLane;
	meStatTrPhaseIter			: E_StaticTrafficPhase;
	meAdaptTrPhaseIter			: E_AdaptiveTrafficPhase;
END_VAR

(* --- Implementation M10_InitAdaptiveLogic --- *)
															(* This method is triggered via an initialization mechanism.
															   After fetching actual data from the configuration and recalculating it into a suitable structure
															   for the Adaptive Logic Module, the method sets an initialization flag to save computing resources. *)
IF _uliMyConfigVersion <> GVL_SystemConfiguration.guiTrafficStructureChangesCounter THEN 
	
	
															// Populating the structure with settings for the adaptive logic.
															
	_stAdaptiveLogicConfig.tMinTrPhaseGreenTime 					:= GVL_SystemConfiguration.gstConfiguration.stAdaptiveLogic.tMinTrPhaseGreenTime;
	_stAdaptiveLogicConfig.tTrPhaseFlowGapTime 						:= GVL_SystemConfiguration.gstConfiguration.stAdaptiveLogic.tTrPhaseFlowGapTime;
	_stAdaptiveLogicConfig.arGreenExtensionThresholdCoefficients 	:= GVL_SystemConfiguration.gstConfiguration.stAdaptiveLogic.arLoadThresholdCoeffsOfStaticTrPhases;
	_stAdaptiveLogicConfig.alrReferenceObjectReferenceWeights 		:= GVL_SystemConfiguration.gstConfiguration.stAdaptiveLogic.alrRefObjectReferenceWeights;

															// Calculating and populating the array of weights for the 4 static traffic phases.
															
	FOR meStatTrPhaseIter := E_StaticTrafficPhase.F1 TO E_StaticTrafficPhase.F4 DO	
		_stAdaptiveLogicConfig.stNormativeWeights.alrNormativeWeightsStaticTrPhases[meStatTrPhaseIter] := 0.0;
		FOR meStatTrPhaseLanesIter := E_StaticTrPhaseLane.First TO E_StaticTrPhaseLane.Second DO
			_stAdaptiveLogicConfig.stNormativeWeights.alrNormativeWeightsStaticTrPhases[meStatTrPhaseIter] :=
				_stAdaptiveLogicConfig.stNormativeWeights.alrNormativeWeightsStaticTrPhases[meStatTrPhaseIter] +
				GVL_SystemConfiguration.gstConfiguration.stAdaptiveLogic.alrNormativeTrLaneWeights[GVL_StaticTrPhasesStructure.gastStaticTrPhases[meStatTrPhaseIter].aeLanes[meStatTrPhaseLanesIter]];
		END_FOR
	END_FOR

															// Populating the array of adaptive traffic lane values.
															
	FOR meAdaptTrPhaseIter := E_AdaptiveTrafficPhase.F2_3 TO E_AdaptiveTrafficPhase.F4_1 DO
		_stAdaptiveLogicConfig.stNormativeWeights.alrNormativeWeightsAdaptiveTrPhases[meAdaptTrPhaseIter] :=
			GVL_SystemConfiguration.gstConfiguration.stAdaptiveLogic.alrNormativeTrLaneWeights[GVL_StaticTrPhasesStructure.gaeAdaptiveTrPhases[meAdaptTrPhaseIter]];
	END_FOR
	
	_stAdaptiveLogicConfig.stNormativeWeights.lrNormativeIntersectionWeight := 0.0;
	FOR meTrLaneIter := E_TrafficLane.Nr1 TO E_TrafficLane.Nr10 DO
		_stAdaptiveLogicConfig.stNormativeWeights.lrNormativeIntersectionWeight :=
			_stAdaptiveLogicConfig.stNormativeWeights.lrNormativeIntersectionWeight +
			GVL_SystemConfiguration.gstConfiguration.stAdaptiveLogic.alrNormativeTrLaneWeights[meTrLaneIter];
	END_FOR

	_uliMyConfigVersion := GVL_SystemConfiguration.guiTrafficStructureChangesCounter;
END_IF

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M20_UpdatePedPhasesCalls *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_3000_TrafficPlanner/FB_3000_TrafficPlanner *)
(* ------------------------------------------------------------ *)
// Encapsulates the call to the requests aggregator.
METHOD PRIVATE M20_UpdatePedPhasesCalls

(* --- Implementation M20_UpdatePedPhasesCalls --- *)
								(* Calling the block that combines requests from buttons and automation.
								   This is the central point where the final "task list" is formed
								   for the pedestrian phases. *)
   
_fbPedPhasesCallsRequestsAggregator(
    inaxBtnGeneralRequests		:= inaxPedBtnGroupsGeneralRequests,
    inaxAutoRequests			:= inaxAutoRequestActivated,
    inaxiResetLatchedRequest	:= inaxImpResetLatchedPedRequests,
	inaxPedPhasesGreenOn        := inaxPedPhasesGreenOn,
    ineGlobalMode				:= ineGlobalMode,					// Passing the "truth" about the global mode.
    qaxPedPhasesFinalCalls		=> qaxPedPhasesFinalCalls
);

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M30_CallAdaptiveLogic *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_3000_TrafficPlanner/FB_3000_TrafficPlanner *)
(* ------------------------------------------------------------ *)
// Encapsulates the call to the system's analytical core.
METHOD PRIVATE M30_CallAdaptiveLogic

(* --- Implementation M30_CallAdaptiveLogic --- *)
_fbAdaptiveLogic(														// Calling the adaptive logic block, passing all necessary data for analysis.
    inrefDataContainer			:= inrefDataContainer,
    instConfig					:= _stAdaptiveLogicConfig,
    ineGlobalMode				:= ineGlobalMode,						// Passing the "truth" about the global mode.
    inaxPedPhasesFinalCalls		:= qaxPedPhasesFinalCalls,
	inxActiveStatTrPhaseGreenOn	:= inxActiveStatTrPhaseGreenOn,			// Signal from Static Phases Manager.
	ineCurrentStatTrPhase		:= _eCurrentActiveStatTrPhase, 			// Passing the current state.
    inxStatTrPhaseStart			:= _xImpStatTrPhaseStart_ForInternalNet, // Passing the start impulse.
	inaxPedPhasesGreenOn        := inaxPedPhasesGreenOn                 // Passing actual state of pedestrian greens
);

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M40_UpdateStatTrPhasesPlan *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_3000_TrafficPlanner/FB_3000_TrafficPlanner *)
(* ------------------------------------------------------------ *)
METHOD M40_UpdateStatTrPhasesPlan : BOOL
VAR
	meNextCandidateStatTrPhase	: E_StaticTrafficPhase;
	meNextFactStatTrPhase		: E_StaticTrafficPhase;
END_VAR

(* --- Implementation M40_UpdateStatTrPhasesPlan --- *)
															// Processing the start command and resetting output impulses at the beginning of each cycle.
_rtrStartTrigger(CLK := inxSystemOn);

															// --- Step 1: Main State Dispatcher ---
IF ineGlobalMode = E_GlobalMode.Emergency THEN
    _ePlannerCurrentState := E_StaticTrPhaseManagerState.Error;
    _tonPostEmergencyClearanceTimer(IN := FALSE); 			// Reset the clearance timer if it was active.
ELSE
    CASE _ePlannerCurrentState OF
        E_StaticTrPhaseManagerState.Error:
         	_ePlannerCurrentState := E_StaticTrPhaseManagerState.AllRed;	// Exit from emergency.
			
        E_StaticTrPhaseManagerState.AllRed:
															// Post-emergency clearance logic.
            _tonPostEmergencyClearanceTimer(IN := TRUE, PT := GVL_SystemConfiguration.gstConfiguration.tWaitTimeAfterFault);
            IF _tonPostEmergencyClearanceTimer.Q THEN
                _tonPostEmergencyClearanceTimer(IN := FALSE);
                _ePlannerCurrentState := E_StaticTrPhaseManagerState.On;
															// Generating the FIRST start command for F1 after an emergency.
                _eCurrentActiveStatTrPhase := E_StaticTrafficPhase.F1;
                qxImpCmdStatTrPhaseStart := TRUE;
            END_IF

        E_StaticTrPhaseManagerState.Off:
															// Standby logic. This state ensures that the system will not start working 
															// independently without an explicit command from the operator.
															// Here we wait for the global start signal that arrives at the Planner's input.
            IF _rtrStartTrigger.Q THEN 
                _ePlannerCurrentState		:= E_StaticTrPhaseManagerState.On;
                _eCurrentActiveStatTrPhase	:= E_StaticTrafficPhase.F1;
                qxImpCmdStatTrPhaseStart	:= TRUE;
            END_IF

        E_StaticTrPhaseManagerState.On:
															// Normal operation logic.
            
															// Translating the early termination signal (constantly).
			qxTerminateCurrentStatTrPhaseGreen := _fbAdaptiveLogic.qxTerminateCurrentTrPhaseGreen;
			
															// 1. Background diagnostics (Green Termination).
															// Moved to a separate method so it doesn't clutter the code.
			M41_PhaseEarlyTerminationDiagnostics();
			
															// Waiting for the completion report from the Phases Manager.
															// This code is executed when the current phase has ended.
			_ftrGreenEnd(CLK := inxActiveStatTrPhaseGreenOn);			
			
			IF _ftrGreenEnd.Q THEN
			
															// --- Stage 1: Determining the first candidate for the next phase ---
				_eNextCandidateStatTrPhase	:= F_GetNextStaticTrafficPhase(_eCurrentActiveStatTrPhase);
				meNextCandidateStatTrPhase	:= _eNextCandidateStatTrPhase; 				
				meNextFactStatTrPhase		:= _eNextCandidateStatTrPhase;
				
															// --- Stage 2: Checking if we need to skip this candidate ---
															// IMPORTANT: The adaptive logic analyzed exactly this candidate.
				IF _fbAdaptiveLogic.qxSkipNextStatTrPhase THEN
															// Yes, we need to skip it. Determining the next candidate after the skipped one.
					_eNextCandidateStatTrPhase	:= F_GetNextStaticTrafficPhase(_eNextCandidateStatTrPhase);
					meNextFactStatTrPhase		:= _eNextCandidateStatTrPhase;
				END_IF
				
															// Recommendation on the extension coefficient for the next Static traffic phase.
				qeNextStatTrPhaseProlongationCoef := _fbAdaptiveLogic.qeNextStatTrPhaseProlongationCoef;

				M42_PhaseOptimizationDiagnostics (inmeNextCandidateStatTrPhase := meNextCandidateStatTrPhase, inmeNextFactStatTrPhase := meNextFactStatTrPhase);
			
															// --- Final decision ---
				_ePlannedNextStatTrPhase	:= _eNextCandidateStatTrPhase;
				qePlannedNextStatTrPhase	:= _ePlannedNextStatTrPhase;
				
				
				IF qstAdaptiveDiagnostics.stPhaseOptimization.xDecisionSkipNextStaticTrPhase THEN
					qstAdaptiveDiagnostics.stPhaseOptimization.eHMI_NextPhaseSkipDecision := E_HMI_NextPhaseSkipDecision.CandidateSkipped;
					qstAdaptiveDiagnostics.stPhaseOptimization.dwHmiSkipDecisionColor := GVL_ColorPalette.gdwRed; 		// Red
				ELSE
					qstAdaptiveDiagnostics.stPhaseOptimization.eHMI_NextPhaseSkipDecision := E_HMI_NextPhaseSkipDecision.CandidateApproved;
					qstAdaptiveDiagnostics.stPhaseOptimization.dwHmiSkipDecisionColor := GVL_ColorPalette.gdwGreen; 	// Green
				END_IF;
				
				IF qstAdaptiveDiagnostics.stPhaseOptimization.xDecisionExtendNextStaticTrPhase THEN
					qstAdaptiveDiagnostics.stPhaseOptimization.dwHmiExtensionDecisionColor := GVL_ColorPalette.gdwRed; 	// Red
					qstAdaptiveDiagnostics.stPhaseOptimization.eHMI_NextPhaseExtensionDecision := E_HMI_NextPhaseExtensionDecision.ExtensionApproved;
				ELSE
					qstAdaptiveDiagnostics.stPhaseOptimization.dwHmiExtensionDecisionColor := GVL_ColorPalette.gdwGreen; // Green
					qstAdaptiveDiagnostics.stPhaseOptimization.eHMI_NextPhaseExtensionDecision := E_HMI_NextPhaseExtensionDecision.NoExtension;
				END_IF;
				
			END_IF			
			
															// 2. EXECUTION STAGE (At the end of Yellow/Phase)
			IF inxImpStatTrPhaseFinished THEN
															// We simply take what we already decided 3 seconds ago.
				_eCurrentActiveStatTrPhase := _ePlannedNextStatTrPhase;
				qxImpCmdStatTrPhaseStart := TRUE;
			END_IF
			
			qxImpAllStatTrPhasesFinished := TRUE;
    END_CASE
END_IF

															// --- Step 2: Updating outputs ---
															// Outputting the command about the active phase.
qeCmdActiveStatTrPhase := _eCurrentActiveStatTrPhase;

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M41_PhaseEarlyTerminationDiagnostics *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_3000_TrafficPlanner/FB_3000_TrafficPlanner *)
(* ------------------------------------------------------------ *)
METHOD M41_PhaseEarlyTerminationDiagnostics

(* --- Implementation M41_PhaseEarlyTerminationDiagnostics --- *)
															// ------------------------------------------------------------
															// EARLY TERMINATION DIAGNOSTICS (Green Termination)
															// ------------------------------------------------------------

															// Catching the rising edge of the "Terminate Green" signal from the adaptive logic.
_rtrDecisionTerminateCurrentTrPhaseGreen(CLK := _fbAdaptiveLogic.qstPhaseEarlyTerminationDiagnostics.xDecisionTerminateCurrentGreenPhase);

															// --- LIVE STATE BROADCAST (State machine) ---
															// Extracting the ENUM update outside the IF, so the HMI sees stages 0, 1, and 2 "live"!
qstAdaptiveDiagnostics.stPhaseEarlyTermination.eHMI_EarlyTerminationDecision := _fbAdaptiveLogic.qstPhaseEarlyTerminationDiagnostics.eHMI_EarlyTerminationDecision;
	
qstAdaptiveDiagnostics.stPhaseEarlyTermination.dwHmiEarlyTerminationColor := _fbAdaptiveLogic.qstPhaseEarlyTerminationDiagnostics.dwHmiEarlyTerminationColor;
	
															// LIVE CONDITION BROADCAST (so the HMI sees how they gradually become TRUE)
qstAdaptiveDiagnostics.stPhaseEarlyTermination.xConditionMinGreenTimeElapsed := _fbAdaptiveLogic.qstPhaseEarlyTerminationDiagnostics.xConditionMinGreenTimeElapsed;
qstAdaptiveDiagnostics.stPhaseEarlyTermination.xConditionFlowGapTimeElapsed := _fbAdaptiveLogic.qstPhaseEarlyTerminationDiagnostics.xConditionFlowGapTimeElapsed;
qstAdaptiveDiagnostics.stPhaseEarlyTermination.xConditionPedPhaseCallActive := _fbAdaptiveLogic.qstPhaseEarlyTerminationDiagnostics.xConditionPedPhaseCallActive;

IF _rtrDecisionTerminateCurrentTrPhaseGreen.Q THEN
															// Moment of truth. Fixing the final decision.
	qstAdaptiveDiagnostics.stPhaseEarlyTermination.xDecisionTerminateCurrentGreenPhase := TRUE;
	
															// Updating the time to see when this happened.
	qstAdaptiveDiagnostics.todDecisionCurrentPhaseEarlyTermTime := intodCurrentLocalTime;
	qstAdaptiveDiagnostics.udiTotalEarlyTerminationsCounter := qstAdaptiveDiagnostics.udiTotalEarlyTerminationsCounter + 1;
END_IF

															// ------------------------------------------------------------
															// DATA CLEARANCE (Reset)
															// ------------------------------------------------------------
															(* When a NEW phase starts (start impulse), we reset the termination flag, to prepare the diagnostics for a new cycle.
															   But old data will hang on the screen until the next early termination or the start of a new phase.*)	
IF _xImpStatTrPhaseStart_ForInternalNet THEN
	qstAdaptiveDiagnostics.stPhaseEarlyTermination.xDecisionTerminateCurrentGreenPhase := FALSE;
	qstAdaptiveDiagnostics.stPhaseOptimization.eHMI_NextPhaseSkipDecision := E_HMI_NextPhaseSkipDecision.Waiting;
	qstAdaptiveDiagnostics.stPhaseOptimization.dwHmiSkipDecisionColor := GVL_ColorPalette.gdwWhite; // Gray
	qstAdaptiveDiagnostics.todDecisionNextPhaseSkipTime := TOD#00:00:00;
	
	qstAdaptiveDiagnostics.stPhaseOptimization.eHMI_NextPhaseExtensionDecision := E_HMI_NextPhaseExtensionDecision.Waiting;
	qstAdaptiveDiagnostics.stPhaseOptimization.dwHmiExtensionDecisionColor := GVL_ColorPalette.gdwWhite; // Gray
	qstAdaptiveDiagnostics.todDecisionNextPhaseExtensionTime := TOD#00:00:00;
	qstAdaptiveDiagnostics.todDecisionCurrentPhaseEarlyTermTime := TOD#00:00:00;
															(* Other condition flags do not need to be reset, they will simply be overwritten next time.
															   This allows seeing the reason for the last termination as long as possible. *)
END_IF

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M42_PhaseOptimizationDiagnostics *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_3000_TrafficPlanner/FB_3000_TrafficPlanner *)
(* ------------------------------------------------------------ *)
METHOD M42_PhaseOptimizationDiagnostics
VAR_INPUT
	inmeNextCandidateStatTrPhase	: E_StaticTrafficPhase;
	inmeNextFactStatTrPhase			: E_StaticTrafficPhase;
END_VAR

(* --- Implementation M42_PhaseOptimizationDiagnostics --- *)
															// ============================================================
															// DATA LATCHING - Taking a "snapshot"
															// ============================================================

															// Time and context
qstAdaptiveDiagnostics.todPhaseChangeTime 			:= intodCurrentLocalTime;
qstAdaptiveDiagnostics.eCurrentStaticTrPhase 		:= _eCurrentActiveStatTrPhase;
qstAdaptiveDiagnostics.eNextStaticTrPhaseCandidate	:= inmeNextCandidateStatTrPhase;
qstAdaptiveDiagnostics.stPhaseOptimization			:= _fbAdaptiveLogic.qstPhaseOptimizationDiagnostics;

															// Updating statistics
IF qstAdaptiveDiagnostics.stPhaseOptimization.xDecisionSkipNextStaticTrPhase THEN
	qstAdaptiveDiagnostics.todDecisionNextPhaseSkipTime := intodCurrentLocalTime;
	qstAdaptiveDiagnostics.udiTotalSkipsCounter			:= qstAdaptiveDiagnostics.udiTotalSkipsCounter + 1;
END_IF

IF qstAdaptiveDiagnostics.stPhaseOptimization.eDecisionExtensionCoeffNextStaticTrPhase <> E_StaticTrPhaseGreenExtensionCoefficient.Standard THEN
	qstAdaptiveDiagnostics.todDecisionNextPhaseExtensionTime	:= intodCurrentLocalTime;
	qstAdaptiveDiagnostics.udiTotalExtensionsCounter			:= qstAdaptiveDiagnostics.udiTotalExtensionsCounter + 1;
END_IF

qstAdaptiveDiagnostics.eNextStaticTrPhaseActual := inmeNextFactStatTrPhase;