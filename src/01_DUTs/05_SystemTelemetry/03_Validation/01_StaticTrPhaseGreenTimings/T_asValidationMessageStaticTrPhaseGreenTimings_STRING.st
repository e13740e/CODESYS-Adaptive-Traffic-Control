
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_asValidationMessageStaticTrPhaseGreenTimings_STRING *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation/01_StaticTrPhaseGreenTimings *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_asValidationMessageStaticTrPhaseGreenTimings_STRING
	
	PURPOSE:
	Alias for an array of validation messages for static traffic phase green timings.
==================================================================== *)
TYPE T_asValidationMessageStaticTrPhaseGreenTimings_STRING :
	ARRAY [E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4] OF STRING;
END_TYPE