
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aeValidationStateStaticTrPhaseGreenTimings_ENUM *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation/01_StaticTrPhaseGreenTimings *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aeValidationStateStaticTrPhaseGreenTimings_ENUM
	
	PURPOSE:
	Alias for an array of validation states for static traffic phase green timings.
==================================================================== *)
TYPE T_aeValidationStateStaticTrPhaseGreenTimings_ENUM :
	ARRAY [E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4] OF E_ValidationStates;
END_TYPE