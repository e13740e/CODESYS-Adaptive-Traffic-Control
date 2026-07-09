
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_astTimeParametersAdaptiveTrafficPhases_ST *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/Phases *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_astTimeParametersAdaptiveTrafficPhases_ST
	
	PURPOSE:
	Alias for an array of time parameter structures for traffic lights,
	mapped by adaptive traffic phase.
==================================================================== *)
TYPE T_astTimeParametersAdaptiveTrafficPhases_ST :
	ARRAY[E_AdaptiveTrafficPhase.F2_3..E_AdaptiveTrafficPhase.F4_1] OF ST_TrPhaseTrafficLightTimeParams;
END_TYPE