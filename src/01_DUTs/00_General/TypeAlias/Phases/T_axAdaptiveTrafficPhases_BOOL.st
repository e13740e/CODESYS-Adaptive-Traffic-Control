
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_axAdaptiveTrafficPhases_BOOL *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/Phases *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_axAdaptiveTrafficPhases_BOOL
	
	PURPOSE:
	Alias for an array of BOOL values, mapped by adaptive traffic phase.
==================================================================== *)
TYPE T_axAdaptiveTrafficPhases_BOOL :
	ARRAY [E_AdaptiveTrafficPhase.F2_3..E_AdaptiveTrafficPhase.F4_1] OF BOOL;
END_TYPE