
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_PedPhaseLightGreenTimeParams *)
(* Device/PLC Logic/Application/01_DUTs/04_CommandExecutor *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_PedPhaseLightGreenTimeParams
	
	PURPOSE:
	Time parameters of green signal for pedestrian phase traffic light.
==================================================================== *)
TYPE ST_PedPhaseLightGreenTimeParams :
STRUCT
	tGreenSolid		: TIME;		// Duration during which the pedestrian traffic light is solid green, allowing pedestrians to start crossing.
	tGreenBlinking	: TIME;		// Duration during which the pedestrian traffic light is blinking green, warning about the end of the allowed time.
END_STRUCT
END_TYPE