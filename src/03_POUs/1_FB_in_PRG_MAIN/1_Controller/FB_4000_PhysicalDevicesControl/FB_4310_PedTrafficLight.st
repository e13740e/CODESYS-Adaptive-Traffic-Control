
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_4310_PedTrafficLight *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_4000_PhysicalDevicesControl *)
(* ============================================================ *)
(*====================================================================
	Functional Block: FB_4310_PedTrafficLight
	
	PURPOSE:
	Implements the full, self-contained operation logic of one two-section
	pedestrian traffic light, including sound signal control.
	
	WHY IT EXISTS (ARCHITECTURAL DECISION):
	Encapsulates all low-level logic (finite state machine, timers)
	in one reusable object. Accepts a structure with time settings
	as an input, making it flexible and easily
	configurable from the outside, without changing the internal code.
====================================================================*)
FUNCTION_BLOCK FB_4310_PedTrafficLight
VAR_INPUT
    inxImpulsCycleStart			: BOOL;								// Impulse command to start one full working cycle (Green -> Blinking green).
    ineGlobalMode				: E_GlobalMode;						// Interrupt flag. Forcibly turns off the traffic light and returns it to the safe waiting state.
	inaxTicksPackage			: T_axTickPacket_BOOL;
	instGreenTimeConfig			: ST_PedPhaseLightGreenTimeParams;	// Structure with time settings for both stages of the green signal.
																	// Grouping related parameters makes the block's interface cleaner and more organized.
END_VAR
VAR_OUTPUT
    qxRedLampOn					: BOOL;								// Output signal to control the physical red lamp.
    qxGreenLampOn				: BOOL;								// Output signal to control the physical green lamp.
    qxSolidGreenSoundOn			: BOOL;								// Output signal for sound control during solid green.
    qxFlashingGreenSoundOn		: BOOL;								// Output signal for sound control during flashing green.
    qxImpulsCycleFinish			: BOOL;								// Impulse event signaling the complete termination of the working cycle.
END_VAR
VAR
    _ePedTrafficLightState		: E_PedestrianLightState := E_PedestrianLightState.RedWaiting; // Variable storing the current state of the traffic light state machine.
    _tonTimer					: TON;								// The only internal timer, reused to count the duration of both green states.
    _rtrStartTrigger			: R_TRIG;							// Trigger for reliable registration of a one-time start command.
END_VAR

(* --- Implementation FB_4310_PedTrafficLight --- *)
															// --- Step 0: Preparation ---											
_rtrStartTrigger(CLK := inxImpulsCycleStart);				// Convert a potentially long signal at the input to a reliable one-cycle impulse.
							
qxImpulsCycleFinish := FALSE;								// Reset the output impulse at the beginning of each cycle. To guarantee that it will be TRUE only in that one cycle when the cycle actually finishes.

															// --- Step 1: Emergency mode handling ---												
IF ineGlobalMode = E_GlobalMode.Emergency THEN				// "Defense mechanism". Emergency has the highest priority. This block of code guarantees that when
    qxRedLampOn := FALSE;									// an emergency is active, the traffic light will be immediately transferred to a safe (off) state, and no other logic will be executed.
    qxGreenLampOn := FALSE;
    qxSolidGreenSoundOn := FALSE;
    qxFlashingGreenSoundOn := FALSE;
    _ePedTrafficLightState := E_PedestrianLightState.RedWaiting;
    _tonTimer(IN := FALSE);
    RETURN;
END_IF
							
CASE _ePedTrafficLightState OF								// --- Step 2: Main finite state machine ---
									
    E_PedestrianLightState.RedWaiting:						// Set outputs for the safe waiting state.
		qxRedLampOn := TRUE;
		qxGreenLampOn := FALSE;
		qxSolidGreenSoundOn := FALSE;
		qxFlashingGreenSoundOn := FALSE;
		_tonTimer(IN := FALSE);
																	
        IF _rtrStartTrigger.Q AND NOT (ineGlobalMode = E_GlobalMode.Emergency) THEN	// Condition for transition to the active cycle: start impulse received.
            _ePedTrafficLightState := E_PedestrianLightState.GreenSolid;
        END_IF
									
    E_PedestrianLightState.GreenSolid:						// Set outputs for the "solid green" state.
		qxRedLampOn := FALSE;
		qxGreenLampOn := TRUE;
		qxSolidGreenSoundOn := inaxTicksPackage[E_Tick._5Hz100ms];
		qxFlashingGreenSoundOn := FALSE;
		_tonTimer(IN := TRUE, PT := instGreenTimeConfig.tGreenSolid);        		
						
        IF _tonTimer.Q THEN									// Condition for transition to the next state: time for solid green has elapsed.
            _tonTimer(IN := FALSE);
            _ePedTrafficLightState := E_PedestrianLightState.GreenBlinking;
        END_IF
										
    E_PedestrianLightState.GreenBlinking:					// Set outputs for the "blinking green" state.
		qxRedLampOn := FALSE;
		qxSolidGreenSoundOn := FALSE;
		qxFlashingGreenSoundOn := inaxTicksPackage[E_Tick._10Hz50ms];														
		qxGreenLampOn := inaxTicksPackage[E_Tick._2Hz250ms];			// The behavior of the green lamp now completely depends on the external clock signal.
		_tonTimer(IN := TRUE, PT := instGreenTimeConfig.tGreenBlinking);        
							
        IF _tonTimer.Q THEN									// Condition for cycle completion: time for blinking green has elapsed.
			_tonTimer(IN := FALSE);
			qxImpulsCycleFinish := TRUE; 									// Generate a completion report impulse.
			_ePedTrafficLightState := E_PedestrianLightState.RedWaiting;	// Return to the safe waiting state.
        END_IF
END_CASE