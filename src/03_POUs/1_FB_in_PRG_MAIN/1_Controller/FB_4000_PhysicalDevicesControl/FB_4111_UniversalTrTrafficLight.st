
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_4111_UniversalTrTrafficLight *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_4000_PhysicalDevicesControl *)
(* ============================================================ *)
(*====================================================================
	Functional Block: FB_4111_UniversalTrTrafficLight
	
	PURPOSE:
	Implements the full, self-contained operation logic of one three-section
	traffic light. It is the basic "executor" in the system.
	
	WHY IT EXISTS (ARCHITECTURAL DECISION):
	Encapsulates all low-level logic (finite state machine, timers)
	in one reusable object. Universality is achieved
	thanks to two operation modes (standard and adaptive), allowing
	the use of the same block for both static and
	adaptive phases, significantly simplifying the architecture.
====================================================================*)
FUNCTION_BLOCK FB_4111_UniversalTrTrafficLight
VAR_INPUT
	inMyNr								: E_TrafficLane;	
    ineTrafficLightMode					: E_TrafficLightMode;				// Key switch that determines the algorithm of the green phase operation.
    inxImpulsCycleStart					: BOOL;								// Impulse command to start one full working cycle (Red+Yellow -> Green -> Yellow).
    ineGlobalMode						: E_GlobalMode; 					////////
    inxTick_2Hz250ms					: BOOL;								// External clock signal used to create a blinking effect in emergency mode.
															// --- Time settings for cycle states ---
    intRedYellowTime					: TIME;								// Duration of the "Red+Yellow" state.
    intYellowTime						: TIME;								// Duration of the "Yellow" state.
															// --- Inputs specific to modes ---
    intGreenTimeForStandardMode			: TIME;								// Duration of the green signal. USED ONLY in standard (autonomous) mode.
    inxGreenPermissionForAdaptMode		: BOOL;								// Flag-permission for the green signal. USED ONLY in adaptive (controlled) mode.
	inxTerminateCurrentStatTrPhaseGreen	: BOOL;
END_VAR
VAR_OUTPUT
    qxRedLampOn							: BOOL;								// Output signal to control the physical red lamp.
    qxYellowLampOn						: BOOL;								// Output signal to control the physical yellow lamp.
    qxGreenLampOn						: BOOL;								// Output signal to control the physical green lamp.
    qxImpulsCycleFinish					: BOOL;								// Impulse event signaling the complete termination of the working cycle.
	qxCycleActive 						: BOOL; 							// Flag that is TRUE during the entire active working cycle of the traffic light (from Red+Yellow to the end of Yellow).
																	// Provides external control blocks (phase managers) with a reliable way to track whether the traffic light has finished its work.
	qtCurrentTimerET					: TIME; 							// Current elapsed time to transmit to visualization
END_VAR
VAR		
    _eTrTrafficLightState				: E_TrafficLightState := E_TrafficLightState.RedWaiting;	// Variable storing the current state of the traffic light state machine.
    _tonTimer							: TON;								// The only internal timer, reused to count the duration of all time states.
    _rtrStartTrigger					: R_TRIG;							// Trigger for reliable registration of a one-time start command.
	
															// --- Variables for manual implementation of falling edge detector ---
    _xCycleActive   					: BOOL;								// Internal flag that is TRUE during the entire active working cycle.
	_xPreviousCycleStateActive  		: BOOL;								// "Memory for one cycle". Stores the value of _xCycleActive from the previous scan cycle.
END_VAR

(* --- Implementation FB_4111_UniversalTrTrafficLight --- *)
											
_rtrStartTrigger(CLK := inxImpulsCycleStart);				// Convert a potentially long signal at the input to a reliable one-cycle impulse.

							
CASE _eTrTrafficLightState OF								// Main finite state machine implementing the logic of the traffic light.
	
															// -----------------------------------------------------------------
															// State 0: OFF (Initialization)
															// -----------------------------------------------------------------
    E_TrafficLightState.Off:								// Guarantees that at the first start all lamps will be turned off before moving to the safe waiting state.
        qxRedLampOn				:= FALSE; 					// Turn off the red lamp.
        qxYellowLampOn			:= FALSE; 					// Turn off the yellow lamp.
        qxGreenLampOn			:= FALSE; 					// Turn off the green lamp.
        _eTrTrafficLightState	:= E_TrafficLightState.RedWaiting; // Immediately go to the safe waiting state.

															// -----------------------------------------------------------------
															// State 1: RED (Waiting for start)
															// -----------------------------------------------------------------	
    E_TrafficLightState.RedWaiting:
        qxRedLampOn				:= TRUE;					// Turn on the red lamp.
        qxYellowLampOn			:= FALSE;					// Turn off the yellow lamp.
        qxGreenLampOn			:= FALSE;					// Turn off the green lamp.
        _xCycleActive			:= FALSE;					// Mark that the cycle is not active.
        _tonTimer				(IN := FALSE);				// Guaranteed reset of the timer.

															// Checking conditions for exiting the waiting state.
        IF ineGlobalMode = E_GlobalMode.Emergency THEN		// If an emergency signal was received...
            _eTrTrafficLightState := E_TrafficLightState.YellowBlinking;	// ...switch to blinking mode.
        ELSIF _rtrStartTrigger.Q THEN										// Otherwise, if a start impulse is detected...
            _eTrTrafficLightState := E_TrafficLightState.RedYellow;			// ...start the cycle from red-yellow.
        END_IF

															// -----------------------------------------------------------------
															// State 2: RED + YELLOW (Preparation for movement)
															// -----------------------------------------------------------------
	E_TrafficLightState.RedYellow:
        _xCycleActive			:= TRUE;  					// Mark that the cycle is now active.
        qxRedLampOn				:= TRUE;  					// Turn on the red lamp.
        qxYellowLampOn			:= TRUE;  					// Turn on the yellow lamp.
        qxGreenLampOn			:= FALSE; 					// Turn off the green lamp.
        _tonTimer				(IN := TRUE, PT := intRedYellowTime); // Start the timer for this phase.
		
													
        IF ineGlobalMode = E_GlobalMode.Emergency THEN		// Emergency has the highest priority and must interrupt any state.
			_eTrTrafficLightState := E_TrafficLightState.YellowBlinking;
		END_IF

        IF _tonTimer.Q THEN 								// When the red-yellow time is over...
            _tonTimer(IN := FALSE);				 				// ...reset the timer...
            _eTrTrafficLightState := E_TrafficLightState.Green; // ...and go to the green signal.
        END_IF

															// -----------------------------------------------------------------
															// State 3: GREEN (!!! KEY CHANGE - LOGIC BRANCHING !!!)
															// -----------------------------------------------------------------
	E_TrafficLightState.Green:
        _xCycleActive			:= TRUE;  					// Cycle is still active.
        qxRedLampOn				:= FALSE; 					// Turn off the red lamp.
        qxYellowLampOn     		:= FALSE; 					// Turn off the yellow lamp.
        qxGreenLampOn			:= TRUE;  					// Turn on the green lamp.
        
													
        IF ineGlobalMode = E_GlobalMode.Emergency THEN		// Emergency has the highest priority and must interrupt any state.
			_eTrTrafficLightState := E_TrafficLightState.YellowBlinking;
		END_IF

								
        CASE ineTrafficLightMode OF							// Branching of logic depending on the selected operating mode. The key mechanism providing universality of the block.
										
            E_TrafficLightMode.Standard:					// In standard mode, the duration of green is determined by the internal timer.
                _tonTimer(IN := TRUE, PT := intGreenTimeForStandardMode);		// ...we use the internal timer with the Time_Green setting.
                IF _tonTimer.Q OR inxTerminateCurrentStatTrPhaseGreen THEN		// If the timer time is out or a command for early termination was received from FB_AdaptiveLogic
                    _tonTimer(IN := FALSE);										// ...reset the timer...
                    _eTrTrafficLightState := E_TrafficLightState.Yellow;		// ...and move to yellow.
                END_IF
				
										
            E_TrafficLightMode.Adaptive:					// In adaptive mode, the duration of green is controlled from the outside. Transition to yellow happens on command (when permission disappears).
															// The internal timer is not used in this mode for the green phase!
                IF NOT inxGreenPermissionForAdaptMode THEN					// ...we wait for an external command (EnableGreen signal will become FALSE).
                    _eTrTrafficLightState := E_TrafficLightState.Yellow;	// As soon as the command is received, immediately go to yellow.
                END_IF
        END_CASE

															// -----------------------------------------------------------------
															// State 4: YELLOW (Movement termination warning)
															// -----------------------------------------------------------------
    E_TrafficLightState.Yellow:
        _xCycleActive			:= TRUE;  					// Cycle is still active.
        qxRedLampOn				:= FALSE; 					// Turn off the red lamp.
        qxYellowLampOn			:= TRUE;  					// Turn on the yellow lamp.
        qxGreenLampOn			:= FALSE; 					// Turn off the green lamp.
        _tonTimer(IN := TRUE, PT := intYellowTime); 		// Start the timer for the yellow phase.

        IF ineGlobalMode = E_GlobalMode.Emergency THEN		// Check for emergency.
			_eTrTrafficLightState := E_TrafficLightState.YellowBlinking;
		END_IF

        IF _tonTimer.Q THEN									// When the yellow time is over...
            _tonTimer(IN := FALSE);										// ...reset the timer...
            _eTrTrafficLightState := E_TrafficLightState.RedWaiting;	// ...and return to the safe red waiting state.
        END_IF

															// -----------------------------------------------------------------
															// State 5: BLINKING YELLOW (Emergency mode)
															// -----------------------------------------------------------------
    E_TrafficLightState.YellowBlinking:
        qxRedLampOn				:= FALSE; 					// Turn off the red lamp.
        qxGreenLampOn			:= FALSE; 					// Turn off the green lamp.
        _xCycleActive			:= FALSE; 					// Cycle is not active.
        qxYellowLampOn     		:= inxTick_2Hz250ms; 		// The lamp's behavior depends entirely on the external clock signal.

        IF NOT (ineGlobalMode = E_GlobalMode.Emergency) THEN // If the emergency signal disappeared...
            qxYellowLampOn := FALSE;									// ...guaranteed turn off the yellow lamp...
            _eTrTrafficLightState := E_TrafficLightState.RedWaiting;	// ...and return to the safe red state.
        END_IF
END_CASE

															// Transmit the final internal activity state to the public output
qxCycleActive := _xCycleActive;

															// Manual implementation of a falling edge detector for the _xCycleActive flag.
															// Generates a reliable one-cycle impulse at the moment when the active working cycle finishes (transitions from TRUE to FALSE).
qxImpulsCycleFinish := _xPreviousCycleStateActive AND NOT _xCycleActive;
_xPreviousCycleStateActive := _xCycleActive; 				// Save the current 'InternalActive' state for comparison in the next cycle.

qtCurrentTimerET	:= _tonTimer.ET;