
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_axChangeDetStateRefObjectReferenceWeights_BOOL *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection/06_RefObjectReferenceWeights *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_axChangeDetStateRefObjectReferenceWeights_BOOL
	
	PURPOSE:
	Alias for an array of change detection states for reference object reference weights.
==================================================================== *)
TYPE T_axChangeDetStateRefObjectReferenceWeights_BOOL :
	ARRAY[E_ReferenceObject.Nr1..E_ReferenceObject.Nr8] OF BOOL;
END_TYPE