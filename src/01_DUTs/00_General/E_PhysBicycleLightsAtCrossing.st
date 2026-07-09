
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_PhysBicycleLightsAtCrossing *)
(* Device/PLC Logic/Application/01_DUTs/00_General *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_PhysBicycleLightsAtCrossing
	
	PURPOSE:
	Provides unique, named identifiers for physical bicycle traffic lights at a crossing.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_PhysBicycleLightsAtCrossing :
(
	Nr1,
	Nr2,
	Nr3,
	Nr4
);
END_TYPE