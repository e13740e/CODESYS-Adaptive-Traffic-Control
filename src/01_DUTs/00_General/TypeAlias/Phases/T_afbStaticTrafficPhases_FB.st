
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_afbStaticTrafficPhases_FB *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/Phases *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_afbStaticTrafficPhases_FB
	
	PURPOSE:
	Alias for an array of static traffic phase function blocks.
==================================================================== *)
TYPE T_afbStaticTrafficPhases_FB :
	ARRAY [E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4] OF FB_4110_StatTrPhase;
END_TYPE