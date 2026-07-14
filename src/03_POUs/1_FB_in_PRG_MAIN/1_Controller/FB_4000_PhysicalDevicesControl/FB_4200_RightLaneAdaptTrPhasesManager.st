
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_4200_RightLaneAdaptTrPhasesManager *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_4000_PhysicalDevicesControl *)
(* ============================================================ *)
(* =========================================================================
	Functional Block: FB_4200_RightLaneAdaptTrPhasesManager
	
	PURPOSE:
	Implements the full control logic for all adaptive traffic
	phases serving individual right-turn lanes.
	
	WHY IT EXISTS (ARCHITECTURAL DECISION):
	This block encapsulates complex synchronization and conditional
	prolongation logic that is unique to adaptive phases. Using
	a universal FOR loop and an external configuration structure
	(GVL_AdaptiveTrPhasesConfig) makes this block fully data-driven,
	flexible, and easily scalable for adding new
	adaptive phases without modifying code.
========================================================================= *)
FUNCTION_BLOCK FB_4200_RightLaneAdaptTrPhasesManager
VAR_INPUT
															// --- Signals from the traffic manager (Director) ---
	inePlannedNextStatTrPhase			: E_StaticTrafficPhase;				// Signal for the Adaptive Phase Manager sent from the Planner.
    ineCurrentStatTrPhase				: E_StaticTrafficPhase;				// Current active STATIC phase. Used to determine start and finish conditions.
    inxImpCmdStatTrPhaseStart			: BOOL;								// Impulse to start a new STATIC phase. Serves as a trigger to start the corresponding adaptive phase.
    inxActiveStatTrPhaseGreenOn			: BOOL;								// Flag that is TRUE when green is on during the current STATIC phase. Used to determine the moment of the decision about prolongation.
															// --- Signals from the pedestrian system ---
    inaxPedPhasesFinalCalls				: T_axPedestrianCrossings_BOOL;		// Array of final calls for pedestrian phases. Used to check for conflicting requests blocking prolongation.
	
    ineGlobalMode						: E_GlobalMode;						// Global mode.
    inxTick_2Hz250ms					: BOOL;								// Global clock signal for blinking in emergency mode.
	inapfbAdaptTrPhasesTrafficLights 	: T_apfbTrafficLightsAdaptivePhases_POINTER_TO_FB;	// Array of references to traffic light objects managed by this manager.
END_VAR
VAR
	_ertrAdaptPhaseStartTrigger			: T_artrAdaptivePhases_R_TRIG;		// Array of triggers, each responsible for registering the start of one adaptive phase.
																			// Although declaring a single instance is absolutely possible, an array provides readability and 
																			// state isolation, ensuring that the logic of starting one phase does not affect another.
																												   
	_ftrActiveStatTrPhaseGreenFinishTrigger	: F_TRIG;						// The single trigger that registers the moment of the green signal termination on any static phase.
	_eRightLaneState 					: T_aeRightLaneStatesAdaptPhases_ENUM; // Array storing the current state for the state machine of each adaptive phase.
	_bGreenAllowedForLane				: T_axAdaptiveTrafficPhases_BOOL;	// Array of permission flags controlling the green signal of each adaptive traffic light.
	
															// --- Service variables for the loop ---
	_eAdaptTrPhase						: E_AdaptiveTrafficPhase;			// Iterator for sequentially processing all adaptive phases.
	_stCurrentConfig					: ST_AdaptiveTrPhaseConditionsConfig; // Local copy of the configuration for the current adaptive phase in the loop. Improves readability, ensures data atomicity during one iteration.
	_stPhaseTimeSettings				: T_astTimeParametersAdaptiveTrafficPhases_ST; // Array of time settings for each adaptive traffic light.														   
												
															// --- Intermediate "explanatory" variables to improve code readability ---
															// Break down complex logical conditions into simple, named parts, making the code inside the loop self-documenting.
	_xAdaptPhaseStartCondition			: BOOL;								// Flag that is TRUE when all conditions for starting the current adaptive phase are met.
	_xImpStartStatPhaseGreenEnd			: BOOL;								// Impulse that is TRUE when the green signal ends on the "start" static phase.
	_xImpProlongedStatPhaseGreenEnd		: BOOL;								// Impulse that is TRUE when the green signal ends on the "prolonged" static phase.
	_xConflictPedCallExists				: BOOL;								// Flag that is TRUE if a conflicting pedestrian call exists for the current adaptive phase.
	_xInappropriateNextStatTrPhase		: BOOL;								// Flag that is TRUE if the next Static TrPhase to be started is not a phase with which the current adaptive phase can be prolonged (due to the decision made to skip the next phase).
END_VAR

(* --- Implementation FB_4200_RightLaneAdaptTrPhasesManager --- *)
IF inapfbAdaptTrPhasesTrafficLights[E_AdaptiveTrafficPhase.F2_3] = 0 OR inapfbAdaptTrPhasesTrafficLights[E_AdaptiveTrafficPhase.F4_1] = 0 THEN
    RETURN; 														// If we weren't passed traffic lights, do nothing
END_IF

															// --- Step 1: Preparation of universal signals ---
															// Register the event of the green signal termination on any static phase. Universal for all state machines inside the block.
_ftrActiveStatTrPhaseGreenFinishTrigger(CLK := inxActiveStatTrPhaseGreenOn);

															// --- Step 2: Main universal processing loop ---
															// This approach eliminates code duplication. All logic is written once and automatically applied
															// to each adaptive phase, guided by the data from the configuration structure.
FOR _eAdaptTrPhase :=  E_AdaptiveTrafficPhase.F2_3 TO  E_AdaptiveTrafficPhase.F4_1 DO
	
															// --- Step 2.1: Preparation of data and conditions for the current iteration ---
															// Obtain configuration for the currently processed adaptive phase.
	_stCurrentConfig := GVL_AdaptiveTrPhasesConfig.gastPhaseWorkingConditions[_eAdaptTrPhase];

															// Calculate all logical conditions once at the beginning of the loop. This makes the subsequent code (CASE) much cleaner and easier to read.
	_xAdaptPhaseStartCondition		:= inxImpCmdStatTrPhaseStart AND (ineCurrentStatTrPhase = _stCurrentConfig.eStaticTrPhaseForStart);
	_xImpStartStatPhaseGreenEnd		:= _ftrActiveStatTrPhaseGreenFinishTrigger.Q AND_THEN (ineCurrentStatTrPhase = _stCurrentConfig.eStaticTrPhaseForStart);
	_xImpProlongedStatPhaseGreenEnd := _ftrActiveStatTrPhaseGreenFinishTrigger.Q AND_THEN (ineCurrentStatTrPhase =  _stCurrentConfig.eStaticTrPhaseForExtension);
	_xConflictPedCallExists			:= inaxPedPhasesFinalCalls[_stCurrentConfig.eConflictingPedCrossing];
	_xInappropriateNextStatTrPhase	:= inePlannedNextStatTrPhase <> _stCurrentConfig.eStaticTrPhaseForExtension;


															// --- Step 2.1.1: Preparation of basic time parameters ---
															// An adaptive phase always "inherits" its timings for red-yellow and green from its corresponding "start" static phase.
															// Pre-fill the structure with these basic values.

															// The duration of the red-yellow signal is taken from the corresponding start static phase.
	_stPhaseTimeSettings[_eAdaptTrPhase].tRedYellow := GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astTimings[_stCurrentConfig.eStaticTrPhaseForStart].tRedYellow;

															// The duration of green (which is used only as a stub in adaptive mode) is also taken from the start phase.
	_stPhaseTimeSettings[_eAdaptTrPhase].tGreen := GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astTimings[_stCurrentConfig.eStaticTrPhaseForStart].tGreen;

															// Prepare a unique start trigger for the current adaptive phase.
	_ertrAdaptPhaseStartTrigger[_eAdaptTrPhase](CLK := _xAdaptPhaseStartCondition);

															// --- Step 2.2: Finite state machine for the current adaptive phase ---
	CASE _eRightLaneState[_eAdaptTrPhase] OF

		E_RightLaneState.Waiting:
															
			IF _ertrAdaptPhaseStartTrigger[_eAdaptTrPhase].Q THEN	// Condition for transition to the active state: the corresponding start trigger fired.
				_bGreenAllowedForLane[_eAdaptTrPhase] := TRUE;								// ...immediately allow it to glow green.
				_eRightLaneState[_eAdaptTrPhase] := E_RightLaneState.ActiveSyncStaticPhase; // ...go to the active state.
			END_IF
		
		E_RightLaneState.ActiveSyncStaticPhase:		
											
			IF _xImpStartStatPhaseGreenEnd THEN				// Condition for further transition: the green signal on the "start" static phase has finished.
															
				IF _xConflictPedCallExists OR _xInappropriateNextStatTrPhase THEN	// Check if there is a conflicting pedestrian request blocking prolongation.				
															
					_bGreenAllowedForLane[_eAdaptTrPhase] := FALSE;					// There is a conflict. Revoke permission for green and return to waiting.
					_eRightLaneState[_eAdaptTrPhase] := E_RightLaneState.Waiting;
				
															// Set the duration of the yellow signal. Since prolongation is canceled, the adaptive phase must finish its cycle
															// synchronously with its "start" static phase, so we take the yellow time from it.
					_stPhaseTimeSettings[_eAdaptTrPhase].tYellow := GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astTimings[_stCurrentConfig.eStaticTrPhaseForStart].tYellow;
				ELSE
															// No conflict. Switch to prolongation mode, keeping permission for green active.
					_eRightLaneState[_eAdaptTrPhase] := E_RightLaneState.ExtendedSyncStaticPhase;
				
															// Set the duration of the yellow signal. Since the phase will be prolonged, its completion will be synchronized with the
															// NEXT ("prolonged") static phase. Therefore, we pre-take the yellow signal time precisely from this future phase.
					_stPhaseTimeSettings[_eAdaptTrPhase].tYellow := GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astTimings[_stCurrentConfig.eStaticTrPhaseForExtension].tYellow;
				END_IF
			END_IF

		E_RightLaneState.ExtendedSyncStaticPhase:												
			IF _xImpProlongedStatPhaseGreenEnd THEN			// Condition for ending prolongation: the green signal on the "prolonged" static phase has ended.
				_bGreenAllowedForLane[_eAdaptTrPhase] := FALSE;
				_eRightLaneState[_eAdaptTrPhase] := E_RightLaneState.Waiting;
			END_IF
	END_CASE
	
													
	inapfbAdaptTrPhasesTrafficLights[_eAdaptTrPhase]^(		// Call the corresponding traffic light, passing it the calculated commands and settings.
		inMyNr									:= GVL_StaticTrPhasesStructure.gaeAdaptiveTrPhases[_eAdaptTrPhase],
		ineTrafficLightMode						:= E_TrafficLightMode.Adaptive, 		// WHY: This manager controls only adaptive phases, so the mode is always adaptive.
		inxImpulsCycleStart						:= _ertrAdaptPhaseStartTrigger[_eAdaptTrPhase].Q,
		inxGreenPermissionForAdaptMode			:= _bGreenAllowedForLane[_eAdaptTrPhase],
		ineGlobalMode        					:= ineGlobalMode,
		inxTick_2Hz250ms      					:= inxTick_2Hz250ms,
		intRedYellowTime						:= _stPhaseTimeSettings[_eAdaptTrPhase].tRedYellow,
		intGreenTimeForStandardMode				:= _stPhaseTimeSettings[_eAdaptTrPhase].tGreen,
		intYellowTime							:= _stPhaseTimeSettings[_eAdaptTrPhase].tYellow
    );
END_FOR