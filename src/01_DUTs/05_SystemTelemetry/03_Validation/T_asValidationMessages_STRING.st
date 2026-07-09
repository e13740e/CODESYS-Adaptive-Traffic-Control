
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_asValidationMessages_STRING *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_asValidationMessages_STRING
	
	PURPOSE:
	Alias for an array of strings mapped directly to the E_ValidationStates enumeration.
	
	Provides a quick lookup table to convert a raw validation state (Neutral, 
	Successful, Error) into a localized, human-readable message string to be 
	displayed on the operator panel.
==================================================================== *)
TYPE T_asValidationMessages_STRING :
	ARRAY [E_ValidationStates.Neutral..E_ValidationStates.Error] OF STRING(255);
END_TYPE