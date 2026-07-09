
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_astTimeParametersStaticTrafficPhases_ST *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/Phases *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_astTimeParametersStaticTrafficPhases_ST
	
	PURPOSE:
	Alias for an array of time parameter structures for traffic lights,
	mapped by static traffic phase.
==================================================================== *)
TYPE T_astTimeParametersStaticTrafficPhases_ST :
	ARRAY[E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4] OF ST_TrPhaseTrafficLightTimeParams;
END_TYPE