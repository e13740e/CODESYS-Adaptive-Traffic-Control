
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_artrAdaptivePhases_R_TRIG *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/Phases *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_artrAdaptivePhases_R_TRIG
	
	PURPOSE:
	Alias for an array of R_TRIG triggers, mapped by adaptive traffic phase.
==================================================================== *)
TYPE T_artrAdaptivePhases_R_TRIG :
	ARRAY [E_AdaptiveTrafficPhase.F2_3..E_AdaptiveTrafficPhase.F4_1] OF R_TRIG;
END_TYPE