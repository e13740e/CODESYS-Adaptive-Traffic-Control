
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_ReferenceObject *)
(* Device/PLC Logic/Application/01_DUTs/00_General *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_ReferenceObject
	
	PURPOSE:
	Provides unique, named identifiers for each static
	reference object (from Nr1 to Nr8) used for
	calibration and validation of the video analytics system.
	
	APPLICATION:
	Serves as an index for arrays that store reference values
	of the weight of reference objects and the results of their measurement by cameras.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_ReferenceObject :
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
