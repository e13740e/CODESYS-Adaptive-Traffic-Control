
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aaxChangeDetStateStaticTrPhaseGreenTimingsExtensionCoeffs_BOOL *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection/02_StaticTrPhaseGreenTimingsExtensionCoeffsz *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aaxChangeDetStateStaticTrPhaseGreenTimingsExtensionCoeffs_BOOL
	
	PURPOSE:
	Alias for a 2D array of change detection states for green timings extension coefficients.
==================================================================== *)
TYPE T_aaxChangeDetStateStaticTrPhaseGreenTimingsExtensionCoeffs_BOOL :
	ARRAY[E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4]
		OF ARRAY[E_StaticTrPhaseGreenExtensionCoefficient.Standard..E_StaticTrPhaseGreenExtensionCoefficient.Maximum]
			OF BOOL;
END_TYPE