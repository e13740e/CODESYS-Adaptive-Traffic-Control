
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_axChangeDetStateNormativeTrLaneWeights_BOOL *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection/04_NormativeTrLaneWeights *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_axChangeDetStateNormativeTrLaneWeights_BOOL
	
	PURPOSE:
	Alias for an array of change detection states for normative traffic lane weights.
==================================================================== *)
TYPE T_axChangeDetStateNormativeTrLaneWeights_BOOL :
	ARRAY[E_TrafficLane.Nr1..E_TrafficLane.Nr10] OF BOOL;
END_TYPE