
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_adwWidgetBgColorStaticTrPhaseGreenTimings_DWORD *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection/01_StaticTrPhaseGreenTimings *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_adwWidgetBgColorStaticTrPhaseGreenTimings_DWORD
	
	PURPOSE:
	Alias for an array of widget background colors for static phase green timings.
==================================================================== *)
TYPE T_adwWidgetBgColorStaticTrPhaseGreenTimings_DWORD :
	ARRAY [E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4] OF DWORD;
END_TYPE