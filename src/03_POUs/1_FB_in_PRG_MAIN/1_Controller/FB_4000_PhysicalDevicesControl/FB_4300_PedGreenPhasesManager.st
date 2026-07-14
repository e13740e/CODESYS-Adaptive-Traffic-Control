
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_4300_PedGreenPhasesManager *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_4000_PhysicalDevicesControl *)
(* ============================================================ *)
(*=================================================================
	Functional Block: FB_4300_PedGreenPhasesManager
	
	PURPOSE:
	Manages the lifecycle of all pedestrian traffic lights at the intersection.
	Accepts final, aggregated "calls" and converts them into
	specific start commands for the corresponding traffic light objects.
	
	WHY IT EXISTS (ARCHITECTURAL DECISION):
	This block is the "foreman" for all pedestrian traffic lights. It
	encapsulates the logic of determining a favorable moment to start
	a pedestrian phase (based on data about the active traffic phase)
	and generates signals to reset requests, closing the loop
	"request -> execution -> confirmation".
=================================================================*)
FUNCTION_BLOCK FB_4300_PedGreenPhasesManager
VAR_INPUT
    ineActiveStatTrPhase		: E_StaticTrafficPhase;				// Current active static traffic phase.
    inxImpulsStatTrPhaseStart   : BOOL;								// Impulse to start a new static traffic phase. Is the main trigger for checking conditions.
    inaxPedPhasesFinalCalls		: T_axPedestrianCrossings_BOOL;		// Array of final, aggregated call flags for each pedestrian crossing.
    ineGlobalMode				: E_GlobalMode;						// Global emergency mode flag.
	inaxTicksPackage			: T_axTickPacket_BOOL;	
	inapfbAllPedTrafficLights	: T_apfbPedestrianLights_POINTER_TO_FB;	// Array of references to all instances of pedestrian traffic lights.
END_VAR
VAR_OUTPUT
    qaxResetLatchedPedRequests	: T_axPedestrianCrossings_BOOL; 	// Array of impulse commands to reset latched requests from buttons at the moment Green is turned on.
																	// Signals the call system that the request has been accepted for execution and can be removed from the queue.
END_VAR
VAR
    _ePedCrossing				: E_PedestrianCrossing;				// Iterator for sequentially processing all pedestrian crossings.
	_ePermittingStatTrPhase		: E_StaticTrafficPhase;				// Temporary variable to store the ID of the traffic phase allowing the start of the pedestrian phase from the configuration. Using a temporary variable makes the IF condition more readable.
	_axImpPedTrafficLightStart	: T_axPedestrianCrossings_BOOL;		// Intermediate array storing the generated start impulse commands for each pedestrian traffic light.
END_VAR

(* --- Implementation FB_4300_PedGreenPhasesManager --- *)
IF inapfbAllPedTrafficLights[E_PedestrianCrossing.Nr1] = 0 OR inapfbAllPedTrafficLights[E_PedestrianCrossing.Nr4] = 0 THEN
    RETURN; 												// If we weren't passed traffic lights, do nothing
END_IF
															// --- Step 1: Initialization ---
															// Reset the array of start impulses at the beginning of each cycle.
															// Guarantees that the impulse will be generated only in the cycle where all conditions are met, and will automatically disappear in the next one.
FOR _ePedCrossing := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO
	_axImpPedTrafficLightStart[_ePedCrossing] := FALSE;
END_FOR
															// --- Step 2: Logic for generating start impulses ---
															// We check conditions only when a new static phase starts.
															// There is no sense in analyzing conditions in every cycle, as the pedestrian phase can start only at one specific moment.
IF inxImpulsStatTrPhaseStart THEN
    FOR _ePedCrossing := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO
															// Get from the configuration which exactly static phase is "friendly" for the current pedestrian crossing.
															// Determine the "window of opportunity" - the only static phase during the start of which this pedestrian crossing is allowed to be activated.
		_ePermittingStatTrPhase := GVL_PedPhasesStartWindows.gastPedPhaseToStaticTrPhaseBinding[_ePedCrossing].ePermittingTrPhase;
		
															// Generate a start impulse if BOTH key conditions are met:
															// 1. The current active traffic phase is "friendly" for this crossing.
															// 2. There is a final, confirmed call for this crossing.
		IF (ineActiveStatTrPhase = _ePermittingStatTrPhase) AND (inaxPedPhasesFinalCalls[_ePedCrossing]) THEN
			_axImpPedTrafficLightStart[_ePedCrossing] := TRUE;
		END_IF
	END_FOR
END_IF
															// --- Step 3: Calling all subordinate traffic light objects ---
															// All traffic light instances must be called in each cycle so that their internal state machines and timers work correctly.
FOR _ePedCrossing := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO
	inapfbAllPedTrafficLights[_ePedCrossing]^(
		inxImpulsCycleStart			:= _axImpPedTrafficLightStart[_ePedCrossing],
		ineGlobalMode				:= ineGlobalMode,
		inaxTicksPackage			:= inaxTicksPackage,
		instGreenTimeConfig			:= GVL_SystemConfiguration.gstConfiguration.stPedPhases.astPedTimings[_ePedCrossing]
	);
END_FOR
															// --- Step 4: Forming output confirmation signals ---
															// Generate an impulse to reset the request at the exact moment we give the start command.
															// This closes the logical chain "request -> execution -> confirmation", ensuring that each request will be processed exactly once.
FOR _ePedCrossing := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO
	qaxResetLatchedPedRequests[_ePedCrossing] := _axImpPedTrafficLightStart[_ePedCrossing];
END_FOR