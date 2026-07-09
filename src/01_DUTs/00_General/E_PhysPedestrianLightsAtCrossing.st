
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_PhysPedestrianLightsAtCrossing *)
(* Device/PLC Logic/Application/01_DUTs/00_General *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_PhysPedestrianLightsAtCrossing
	
	PURPOSE:
	Provides unique, named identifiers for physical pedestrian traffic lights at a crossing.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_PhysPedestrianLightsAtCrossing :
(
	Nr1,
	Nr2,
	Nr3,
	Nr4
);
END_TYPE