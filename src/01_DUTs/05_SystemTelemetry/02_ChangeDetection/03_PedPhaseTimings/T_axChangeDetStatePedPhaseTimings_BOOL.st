
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_axChangeDetStatePedPhaseTimings_BOOL *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection/03_PedPhaseTimings *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_axChangeDetStatePedPhaseTimings_BOOL
	
	PURPOSE:
	Alias for an array of change detection states for pedestrian phase timings.
==================================================================== *)
TYPE T_axChangeDetStatePedPhaseTimings_BOOL :
	ARRAY[E_PedestrianCrossing.Nr1..E_PedestrianCrossing.Nr4] OF BOOL;
END_TYPE