
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_adwWidgetBgColorRefObjectReferenceWeights_DWORD *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection/06_RefObjectReferenceWeights *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_adwWidgetBgColorRefObjectReferenceWeights_DWORD
	
	PURPOSE:
	Alias for an array of widget background colors for reference object reference weights.
==================================================================== *)
TYPE T_adwWidgetBgColorRefObjectReferenceWeights_DWORD :
	ARRAY[E_ReferenceObject.Nr1..E_ReferenceObject.Nr8] OF DWORD;
END_TYPE