
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aaeValidationStateStaticTrPhaseGreenTimingsExtensionCoeffs_ENUM *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation/02_StaticTrPhaseGreenTimingsExtensionCoeffsz *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aaeValidationStateStaticTrPhaseGreenTimingsExtensionCoeffs_ENUM
	
	PURPOSE:
	Alias for a 2D array of validation states for static traffic phase green timing extension coefficients.
==================================================================== *)
TYPE T_aaeValidationStateStaticTrPhaseGreenTimingsExtensionCoeffs_ENUM :
	ARRAY[E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4] OF ARRAY[E_StaticTrPhaseGreenExtensionCoefficient.Standard..E_StaticTrPhaseGreenExtensionCoefficient.Maximum] OF E_ValidationStates;
END_TYPE