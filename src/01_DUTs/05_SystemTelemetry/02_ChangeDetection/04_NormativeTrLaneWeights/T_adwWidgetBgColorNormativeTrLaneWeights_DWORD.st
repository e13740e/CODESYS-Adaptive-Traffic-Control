
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_adwWidgetBgColorNormativeTrLaneWeights_DWORD *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection/04_NormativeTrLaneWeights *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_adwWidgetBgColorNormativeTrLaneWeights_DWORD
	
	PURPOSE:
	Alias for an array of widget background colors for normative traffic lane weights.
==================================================================== *)
TYPE T_adwWidgetBgColorNormativeTrLaneWeights_DWORD :
	ARRAY[E_TrafficLane.Nr1..E_TrafficLane.Nr10] OF DWORD;
END_TYPE