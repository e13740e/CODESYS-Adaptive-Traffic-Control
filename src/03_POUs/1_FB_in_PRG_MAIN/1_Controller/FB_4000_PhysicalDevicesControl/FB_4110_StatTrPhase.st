
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_4110_StatTrPhase *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_4000_PhysicalDevicesControl *)
(* ============================================================ *)
(*======================================================================
	Functional Block: FB_4110_StatTrPhase
	
	PURPOSE:
	Manages the lifecycle of a single static traffic phase,
	synchronously starting all traffic lights belonging to it,
	and monitoring their complete termination.
	
	WHY IT EXISTS (ARCHITECTURAL DECISION):
	This block is the "foreman" for a group of traffic lights. It abstracts
	the control of the group, providing the higher level (phase manager) with a simple
	"Start/Done" interface. Using an array of traffic lights as
	VAR_IN_OUT makes the block flexible and scalable for phases with
	a different number of lanes.
======================================================================*)
FUNCTION_BLOCK FB_4110_StatTrPhase
VAR_INPUT
	ineMyID								: E_StaticTrafficPhase;
    inxImpulsCycleStart					: BOOL;								// Impulse command to start the full working cycle of this phase.
    ineGlobalMode						: E_GlobalMode;						// Interrupt flag for transferring all phase traffic lights to emergency mode.
    inxTick_2Hz250ms					: BOOL;								// External clock signal to synchronize blinking in emergency mode.
    instPhaseTimeSettings				: ST_TrPhaseTrafficLightTimeParams;	// Structure with time settings (signal durations) for this phase.
	inapfbStatTrPhaseLanesTrafficLights : T_apfbTrafficLightsOnLanesStaticPhase_POINTER_TO_FB;	
	inxTerminateCurrentStatTrPhaseGreen : BOOL;
END_VAR
VAR_OUTPUT
    qxPhaseActive						: BOOL;								// Flag that is TRUE during the entire active phase cycle. Indicates that the phase is "working".
    qxImpCycleFinish					: BOOL;								// Impulse event signaling the complete termination of the phase (when all its traffic lights have finished their cycles).
	qxPhaseGreenOn						: BOOL;								// Flag that is TRUE when the green signal is on for at least one traffic light in this phase.
	qtCurrentTimerET					: TIME; 							// Current elapsed time to transmit to visualization
END_VAR
VAR_IN_OUT

END_VAR
VAR
	_xAllLaneTrafficLightsFinished 		: BOOL;								// Internal flag to track the completion status of all traffic lights.

	_ePhaseLaneIter						: E_StaticTrPhaseLane;				// Iterator for looping through lanes/traffic lights belonging to the phase.
    _rtrImpulsStart						: R_TRIG;							// Trigger for reliable registration of the start command.
    _ftrImpulsFinish					: F_TRIG;							// Trigger for generating a reliable finish impulse.
    _xPhaseActive						: BOOL;								// Internal "memory" storing the current phase activity state.
END_VAR

(* --- Implementation FB_4110_StatTrPhase --- *)
IF inapfbStatTrPhaseLanesTrafficLights[E_StaticTrPhaseLane.First] = 0 OR inapfbStatTrPhaseLanesTrafficLights[E_StaticTrPhaseLane.Second] = 0 THEN
    RETURN; 														// If we weren't passed traffic lights, do nothing
END_IF
															// --- Step 1: Processing the start command ---
															// Convert a potentially long signal at the input to a reliable one-cycle impulse.
_rtrImpulsStart(CLK := inxImpulsCycleStart);

															// Activate the phase on the start impulse.
															// "AND NOT qxPhaseActive": This is protection against a restart,
															// if a second impulse accidentally comes from the outside while the phase is still active.
IF _rtrImpulsStart.Q AND NOT qxPhaseActive THEN
    _xPhaseActive := TRUE;
END_IF

															// Transmit the internal activity state to the public output.
qxPhaseActive := _xPhaseActive;

FOR _ePhaseLaneIter := E_StaticTrPhaseLane.First TO E_StaticTrPhaseLane.Second DO
	inapfbStatTrPhaseLanesTrafficLights[_ePhaseLaneIter]^(
		inMyNr									:= GVL_StaticTrPhasesStructure.gastStaticTrPhases[ineMyID].aeLanes[_ePhaseLaneIter],
		ineTrafficLightMode						:= E_TrafficLightMode.Standard, 			// WHY: This block controls only static phases, so the mode is always standard.
		inxImpulsCycleStart						:= _rtrImpulsStart.Q AND _xPhaseActive,
		ineGlobalMode							:= ineGlobalMode,
		inxTick_2Hz250ms						:= inxTick_2Hz250ms,
		intRedYellowTime						:= instPhaseTimeSettings.tRedYellow,
		intGreenTimeForStandardMode				:= instPhaseTimeSettings.tGreen,
		intYellowTime      						:= instPhaseTimeSettings.tYellow,
		inxGreenPermissionForAdaptMode			:= FALSE,									// WHY: This input is ignored in standard mode, but must be connected.
		inxTerminateCurrentStatTrPhaseGreen 	:= inxTerminateCurrentStatTrPhaseGreen	
	);
END_FOR

															// --- Step 2: Update internal status ---
_xAllLaneTrafficLightsFinished :=	NOT inapfbStatTrPhaseLanesTrafficLights[E_StaticTrPhaseLane.First]^.qxCycleActive
								AND NOT inapfbStatTrPhaseLanesTrafficLights[E_StaticTrPhaseLane.Second]^.qxCycleActive;

IF _xPhaseActive AND NOT _rtrImpulsStart.Q AND _xAllLaneTrafficLightsFinished THEN
	_xPhaseActive := FALSE;
END_IF

															// --- Step 3: Updating the output status indicators ---
															// Determine if green is on at least one traffic light of this phase.
qxPhaseGreenOn := FALSE;
FOR _ePhaseLaneIter := E_StaticTrPhaseLane.First TO E_StaticTrPhaseLane.Second DO
    IF inapfbStatTrPhaseLanesTrafficLights[_ePhaseLaneIter]^.qxGreenLampOn THEN
        qxPhaseGreenOn := TRUE;
        EXIT;
    END_IF
END_FOR

															// Generate a reliable one-cycle impulse at the moment when the phase stops being active.
_ftrImpulsFinish(CLK := qxPhaseActive);
qxImpCycleFinish := _ftrImpulsFinish.Q;

															// Take the time elapsed from the first traffic light of the phase (they work synchronously) and pass it to the outside for visualization. 
IF inapfbStatTrPhaseLanesTrafficLights[E_StaticTrPhaseLane.First] <> 0 THEN
    qtCurrentTimerET := inapfbStatTrPhaseLanesTrafficLights[E_StaticTrPhaseLane.First]^.qtCurrentTimerET;
ELSE
    qtCurrentTimerET := T#0S;
END_IF