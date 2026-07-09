
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_PedestrianLightState *)
(* Device/PLC Logic/Application/01_DUTs/04_CommandExecutor *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_PedestrianLightState
	
	PURPOSE:
	Defines the set of all possible states for the finite state machine
	that controls the operation of a single pedestrian traffic light
	(FB_PedestrianTrafficLight).
	
	APPLICATION:
	An internal state variable in the traffic light block takes one of
	these values, determining which lamp should be on and what transition
	logic to the next state should be executed.
==================================================================== *)

{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_PedestrianLightState :
	(
		RedWaiting,		// Passive waiting state. The traffic light is red and waiting for an external command to start the cycle. Default state.
		GreenSolid,		// First active state of the cycle. The traffic light is solid green, allowing pedestrians to start crossing. Lasts for a fixed time.
		GreenBlinking	// Second active state of the cycle. The traffic light is blinking green, warning about the end of the allowed time. Ends the cycle and returns the traffic light to the waiting state.
	);
END_TYPE