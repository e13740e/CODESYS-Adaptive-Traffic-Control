
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_1110_TickGenerator *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_1000_DataProvider *)
(* ============================================================ *)
(* =================================================================
   Functional Block: FB_1110_TickGenerator
   
   PURPOSE:
   Creating a single, centralized and perfectly stable
   clock signal (meander) for the entire project.
   
   WHY IT EXISTS (ARCHITECTURAL DECISION):
   Using a single "master" generator instead of many
   individual timers in different parts of the program guarantees perfect
   synchronization of all visual effects (e.g., LED blinking)
   and prevents phase "drift", which could occur due to
   the accumulation of minor errors in the PLC scan cycle time.
   ================================================================= *)
FUNCTION_BLOCK FB_1110_TickGenerator

VAR_INPUT	
    inxEnabled	: BOOL;		(* Enable flag. Serves as the main "switch" for the generator.
							   WHY: Allows external logic to "freeze" the generator's operation, 
							   guaranteeing a safe FALSE state at the output, without resetting 
							   the internal timer state. *)
							   
    intInterval	: TIME;		(* Time setpoint for ONE state (either TRUE or FALSE).
							   WHY: Sets the duration of half the period. 
							   The full blink period will be twice as long (T_period = 2 * intInterval). *)
END_VAR

VAR_OUTPUT
    qxTickState	: BOOL;		(* Final output clock signal.
							   WHY: This is the only public result of the block's operation, 
							   which is consumed by other parts of the system to implement blink effects. *)
END_VAR

VAR	
    _tonTimer	: TON;		(* Internal timer, which is the "heart" of the generator.
							   WHY: Used to accurately measure the duration of each state 
							   (each half of the period). *)
							   
	_xTickState	: BOOL;		(* Internal memory variable that stores the current state of the generator (TRUE or FALSE).
							   WHY: Ensures state persistence between scan cycles, which is 
							   the foundation for any generator or finite state machine. *)
END_VAR

(* --- Implementation FB_1110_TickGenerator --- *)
_tonTimer(IN := inxEnabled, PT := intInterval);	// The main "engine" of the generator. The timer runs continuously while the block is enabled,
												// so that its .Q output can serve as a trigger for state change.
						
IF NOT inxEnabled THEN							// "Guard Clause". WHY: This is an optimization. If the generator is disabled, we immediately exit the block,
    _xTickState := FALSE;						// guaranteeing a safe FALSE state at the output and not executing redundant logic.
    qxTickState := FALSE;
    RETURN;
END_IF
					
IF _tonTimer.Q THEN								// Checking for the state change event. WHY: This block is executed only in that single cycle when the specified interval expires.
    _xTickState := NOT _xTickState;					// This is the core of the oscillator. We invert the internal state.
    _tonTimer(IN := FALSE);								// A critically important step for restarting.
														// WHY: Immediately resetting the timer after it triggers forces it to start
														// a new countdown in the very next cycle. Without this, it would "stick" in the Q=TRUE state,
END_IF													// and the generator would produce a high-frequency signal, changing state in every cycle.

qxTickState := _xTickState;						// Encapsulation principle.
													// WHY: The outside world receives only a copy of the internal state. This protects
													// the generator logic from uncontrolled external changes.