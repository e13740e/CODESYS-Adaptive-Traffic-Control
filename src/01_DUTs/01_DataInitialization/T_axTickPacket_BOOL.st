
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_axTickPacket_BOOL *)
(* Device/PLC Logic/Application/01_DUTs/01_DataInitialization *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_axTickPacket_BOOL
	
	PURPOSE:
	Alias for an array of BOOL values representing the states of
	clock pulses (ticks), mapped by tick frequency.
==================================================================== *)
TYPE T_axTickPacket_BOOL :
	ARRAY [E_Tick._1Hz500ms..E_Tick._10Hz50ms] OF BOOL;
END_TYPE