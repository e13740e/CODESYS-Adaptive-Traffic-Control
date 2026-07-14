
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_3100_PedPhaseRequestsAggregator *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_3000_TrafficPlanner *)
(* ============================================================ *)
(* =================================================================
   Functional Block: FB_3100_PedPhaseRequestsAggregator
   
   PURPOSE:
   Aggregation of all types of requests (from buttons and automation)
   into a single final "call" signal for each pedestrian crossing.
   
   WHY IT EXISTS (ARCHITECTURAL DECISION):
   This block is the central point where it is decided whether there is an active
   demand for servicing a pedestrian crossing. It encapsulates
   the logic of latching requests from buttons and combining them
   with system requests, providing the rest of the program with a simple and
   unambiguous "call exists / no call" signal.
   ================================================================= *)
FUNCTION_BLOCK FB_3100_PedPhaseRequestsAggregator
VAR_INPUT
    inaxBtnGeneralRequests		: T_axPedestrianCrossings_BOOL; 	// Request flag coming from the button group of a single crossing. Signals a physical press.
    inaxAutoRequests			: T_axPedestrianCrossings_BOOL; 	// Request flag coming from the automation system (schedule OR manual control).
    inaxiResetLatchedRequest	: T_axPedestrianCrossings_BOOL; 	// Impulse command to reset the latched request from a button. Needed to "extinguish" the request after it has been accepted for execution, avoiding reactivation.
	inaxPedPhasesGreenOn        : T_axPedestrianCrossings_BOOL;     // Actual state (Green/Blinking Green ON) of pedestrian phases. Blocks phantom presses.
    ineGlobalMode				: E_GlobalMode;						// Global emergency mode flag.
END_VAR
VAR_OUTPUT
    qaxPedPhasesFinalCalls		: T_axPedestrianCrossings_BOOL; 	// Final, aggregated call flag. Result of combining requests from buttons and automation. The only signal the executive logic (phase managers) relies on to make an activation decision.
END_VAR
VAR
    _ePedCrossingIter			: E_PedestrianCrossing; 			// Internal iterator variable for sequential processing of all crossings.
    _axLatchedBtnRequests		: T_axPedestrianCrossings_BOOL;  	// Internal "memory" (latch) for requests coming from buttons. A button request is momentary. This flag latches it and stores it until it is either executed (and reset) or canceled by an emergency.
END_VAR

(* --- Implementation FB_3100_PedPhaseRequestsAggregator --- *)
															// Processing each pedestrian crossing independently in a loop.
FOR _ePedCrossingIter := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO	
		
															// --- Block 1: Button request latching logic ---
    IF inaxBtnGeneralRequests[_ePedCrossingIter] THEN		// If a new request arrived from the button group, latch it in internal memory.
        _axLatchedBtnRequests[_ePedCrossingIter] := TRUE;
    END_IF
	
    IF inaxiResetLatchedRequest[_ePedCrossingIter]
		OR ineGlobalMode = E_GlobalMode.Emergency
		OR inaxPedPhasesGreenOn[_ePedCrossingIter] THEN	// If a reset command arrived, emergency is active, or green is on, clear memory.		
	    	_axLatchedBtnRequests[_ePedCrossingIter] := FALSE;	// Emergency cancels all pending user requests. Also blocks phantom presses during green phase.
    END_IF
	
															// --- Block 2: Forming the final call ---
															// Aggregating requests. The final call is active if there is a latched button request OR an active automation request.		
    qaxPedPhasesFinalCalls[_ePedCrossingIter] := _axLatchedBtnRequests[_ePedCrossingIter] OR inaxAutoRequests[_ePedCrossingIter];
	
															// "Protection mechanism". Emergency mode has the highest priority and must guaranteed "extinguish" any calls,
															// including even forced ones from automation, to avoid dangerous situations.
    IF ineGlobalMode = E_GlobalMode.Emergency THEN
        qaxPedPhasesFinalCalls[_ePedCrossingIter] := FALSE;
    END_IF
END_FOR