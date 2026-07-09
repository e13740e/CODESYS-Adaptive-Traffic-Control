
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_axStaticTrafficPhases_BOOL *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/Phases *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_axStaticTrafficPhases_BOOL
	
	PURPOSE:
	Alias for an array of BOOL values, mapped by static traffic phase.
==================================================================== *)
TYPE T_axStaticTrafficPhases_BOOL :
	ARRAY [E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4] OF BOOL;
END_TYPE