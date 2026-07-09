
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_alrAdaptiveTrafficPhase_LREAL *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/Phases *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_alrAdaptiveTrafficPhase_LREAL
	
	PURPOSE:
	Alias for an array of LREAL values, mapped by adaptive traffic phase.
==================================================================== *)
TYPE T_alrAdaptiveTrafficPhase_LREAL:
	ARRAY[E_AdaptiveTrafficPhase.F2_3..E_AdaptiveTrafficPhase.F4_1] OF LREAL;
END_TYPE