
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aasValidationMessageStaticTrPhaseGreenTimingsExtensionCoeffs_STRING *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation/02_StaticTrPhaseGreenTimingsExtensionCoeffsz *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aasValidationMessageStaticTrPhaseGreenTimingsExtensionCoeffs_STRING
	
	PURPOSE:
	Alias for a 2D array of validation messages for static traffic phase green timing extension coefficients.
==================================================================== *)
TYPE T_aasValidationMessageStaticTrPhaseGreenTimingsExtensionCoeffs_STRING :
	ARRAY[E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4]
		OF ARRAY[E_StaticTrPhaseGreenExtensionCoefficient.Standard..E_StaticTrPhaseGreenExtensionCoefficient.Maximum]
		 	OF STRING;
END_TYPE