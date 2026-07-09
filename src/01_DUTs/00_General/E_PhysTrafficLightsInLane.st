
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_PhysTrafficLightsInLane *)
(* Device/PLC Logic/Application/01_DUTs/00_General *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_PhysTrafficLightsInLane
	
	PURPOSE:
	Provides unique, named identifiers for physical traffic lights in a lane.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_PhysTrafficLightsInLane :
(
	Nr1,
	Nr2
);
END_TYPE