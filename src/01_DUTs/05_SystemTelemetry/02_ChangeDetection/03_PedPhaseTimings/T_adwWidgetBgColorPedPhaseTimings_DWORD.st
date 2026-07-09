
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_adwWidgetBgColorPedPhaseTimings_DWORD *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection/03_PedPhaseTimings *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_adwWidgetBgColorPedPhaseTimings_DWORD
	
	PURPOSE:
	Alias for an array of widget background colors for pedestrian phase timings.
==================================================================== *)
TYPE T_adwWidgetBgColorPedPhaseTimings_DWORD :
	ARRAY[E_PedestrianCrossing.Nr1..E_PedestrianCrossing.Nr4] OF DWORD;
END_TYPE