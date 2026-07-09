
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_PedestrianButton *)
(* Device/PLC Logic/Application/01_DUTs/00_General *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_PedestrianButton
	
	PURPOSE:
	Provides unique named identifiers for pedestrian buttons of a pedestrian crossing.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_PedestrianButton :
	(
		PK_1,
		PK_2,
		PK_3,
		PK_4,
		PK_5,
		PK_6
	) := PK_1;
END_TYPE