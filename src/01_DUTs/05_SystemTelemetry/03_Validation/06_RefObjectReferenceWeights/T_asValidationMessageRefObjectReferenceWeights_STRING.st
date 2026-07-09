
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_asValidationMessageRefObjectReferenceWeights_STRING *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation/06_RefObjectReferenceWeights *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_asValidationMessageRefObjectReferenceWeights_STRING
	
	PURPOSE:
	Alias for an array of validation messages for reference object reference weights.
==================================================================== *)
TYPE T_asValidationMessageRefObjectReferenceWeights_STRING :
	ARRAY[E_ReferenceObject.Nr1..E_ReferenceObject.Nr8] OF STRING;
END_TYPE