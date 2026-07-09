
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aeValidationStateRefObjectReferenceWeights_ENUM *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation/06_RefObjectReferenceWeights *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aeValidationStateRefObjectReferenceWeights_ENUM
	
	PURPOSE:
	Alias for an array of validation states for reference object reference weights.
==================================================================== *)
TYPE T_aeValidationStateRefObjectReferenceWeights_ENUM :
	ARRAY[E_ReferenceObject.Nr1..E_ReferenceObject.Nr8] OF E_ValidationStates;
END_TYPE