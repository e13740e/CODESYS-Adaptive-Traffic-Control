
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_AutoActivationPedGreenPhaseBySchedule *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_AutoActivationPedGreenPhaseBySchedule
	
	PURPOSE:
	Defines the parameters for a single time slot during which the
	pedestrian green phase must be activated automatically,
	regardless of button presses.
	
	APPLICATION:
	An array of instances of this structure (in GVL) forms the complete
	daily automatic activation schedule for all pedestrian crossings.
==================================================================== *)
TYPE ST_AutoActivationPedGreenPhaseBySchedule :
STRUCT
	xModeOn			: BOOL;	// Flag enabling or disabling this specific time slot. If FALSE, the time interval below will be ignored.
	todStartTime	: TOD;	// Time of day when the automatic activation begins.
	todEndTime		: TOD;	// Time of day when the automatic activation ends.
END_STRUCT
END_TYPE