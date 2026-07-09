
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_TrPhaseTrafficLightTimeParams *)
(* Device/PLC Logic/Application/01_DUTs/04_CommandExecutor *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_TrPhaseTrafficLightTimeParams
	
	PURPOSE:
	Combines all time settings (durations) required for one complete
	operating cycle of a traffic light into a single container.
	
	APPLICATION:
	Used to configure traffic phases. An instance of this structure is
	passed to the functional blocks that control the traffic lights
	to set up their internal timers.
==================================================================== *)
TYPE ST_TrPhaseTrafficLightTimeParams :
	STRUCT
		tRedYellow	: TIME;	// Duration of the "Red + Yellow" state, preparing drivers to start moving.
		tGreen		: TIME;	// Base duration of the "Green" state, allowing movement. Dynamically changed in adaptive mode.
		tYellow		: TIME;	// Duration of the "Yellow" state, warning drivers about the end of allowed movement.
	END_STRUCT
END_TYPE