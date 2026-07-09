
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_TrafficLightState *)
(* Device/PLC Logic/Application/01_DUTs/04_CommandExecutor *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_TrafficLightState
	
	PURPOSE:
	Defines the full set of states for the finite state machine that
	controls the operation of the universal traffic light
	(FB_UniversalTrafficLight).
	
	APPLICATION:
	An internal state variable in the traffic light block takes one of
	these values, determining which combination of lamps (red, yellow,
	green) should be active, and what transition logic to the next
	state should be executed.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_TrafficLightState :	
(
	Off,			// Initialization, transitional state upon first start. Ensures all lamps are off before entering safe mode.
	RedWaiting,		// Safe waiting state. Traffic light is red and waiting for a command to start the working cycle. Default state.
	RedYellow,		// Preparation for movement state. Red and yellow lamps are on.
	Green,			// Allowed movement state. Green lamp is on.
	Yellow,			// Movement termination warning state. Yellow lamp is on.
	YellowBlinking	// Fault mode. Yellow lamp is blinking, informing that traffic is not regulated.
) := RedWaiting;
END_TYPE