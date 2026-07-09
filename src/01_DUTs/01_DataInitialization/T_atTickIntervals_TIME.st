
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_atTickIntervals_TIME *)
(* Device/PLC Logic/Application/01_DUTs/01_DataInitialization *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_atTickIntervals_TIME
	
	PURPOSE:
	Alias for an array of TIME values, mapped by tick frequency.
==================================================================== *)
TYPE T_atTickIntervals_TIME :
    ARRAY[E_Tick._1Hz500ms..E_Tick._10Hz50ms] OF TIME;
END_TYPE