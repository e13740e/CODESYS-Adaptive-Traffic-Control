
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_alrTestReferenceObjects_LREAL *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_alrTestReferenceObjects_LREAL
	
	PURPOSE:
	Alias for an array of LREAL values representing test reference objects.
==================================================================== *)
TYPE T_alrTestReferenceObjects_LREAL :
	ARRAY[E_ReferenceObject.Nr1..E_ReferenceObject.Nr8] OF LREAL;
END_TYPE