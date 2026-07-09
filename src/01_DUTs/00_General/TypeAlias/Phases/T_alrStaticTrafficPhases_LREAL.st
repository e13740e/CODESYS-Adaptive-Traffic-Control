
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_alrStaticTrafficPhases_LREAL *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/Phases *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_alrStaticTrafficPhases_LREAL
	
	PURPOSE:
	Alias for an array of LREAL values, mapped by static traffic phase.
==================================================================== *)
TYPE T_alrStaticTrafficPhases_LREAL :
	ARRAY[E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4] OF LREAL;
END_TYPE