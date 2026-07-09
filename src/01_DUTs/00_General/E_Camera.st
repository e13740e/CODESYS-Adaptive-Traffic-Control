
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_Camera *)
(* Device/PLC Logic/Application/01_DUTs/00_General *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_Camera
	
	PURPOSE:
	Provides unique, named identifiers for each camera
	of the video analytics system (from Nr1 to Nr8).
	
	APPLICATION:
	Serves as an index for arrays that store data received
	from specific cameras.
==================================================================== *)

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE E_Camera :
	(
		Nr1,
		Nr2,
		Nr3,
		Nr4,
		Nr5,
		Nr6,
		Nr7,
		Nr8
	) := Nr1;
END_TYPE