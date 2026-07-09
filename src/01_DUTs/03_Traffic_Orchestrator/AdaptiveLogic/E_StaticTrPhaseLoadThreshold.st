
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_StaticTrPhaseLoadThreshold *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator/AdaptiveLogic *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_StaticTrPhaseLoadThreshold
	
	PURPOSE:
	Defines the thresholds for traffic load of static traffic phases.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_StaticTrPhaseLoadThreshold :
	(
		Basic,		// "Significant" exceedance threshold (e.g., 1.3). If the load coefficient exceeds this value, the phase is considered a candidate for extended prolongation.
		Maximum		// "Critical" exceedance threshold (e.g., 1.8). If the load coefficient exceeds this value, the phase is considered a candidate for maximum prolongation.
	);
END_TYPE