
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aadwWidgetBgColorStaticTrPhaseGreenTimingsExtensionCoeffs_DWORD *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection/02_StaticTrPhaseGreenTimingsExtensionCoeffsz *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aadwWidgetBgColorStaticTrPhaseGreenTimingsExtensionCoeffs_DWORD
	
	PURPOSE:
	Alias for a 2D array of widget background colors for green timings extension coefficients.
==================================================================== *)
TYPE T_aadwWidgetBgColorStaticTrPhaseGreenTimingsExtensionCoeffs_DWORD :
	ARRAY[E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4]
		OF ARRAY[E_StaticTrPhaseGreenExtensionCoefficient.Standard..E_StaticTrPhaseGreenExtensionCoefficient.Maximum]
		 	OF DWORD;
END_TYPE