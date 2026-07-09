
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_axChangeDetStateStaticTrPhaseGreenTimings_BOOL *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/02_ChangeDetection/01_StaticTrPhaseGreenTimings *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_axChangeDetStateStaticTrPhaseGreenTimings_BOOL
	
	PURPOSE:
	Alias for an array of change detection states for static phase green timings.
==================================================================== *)
TYPE T_axChangeDetStateStaticTrPhaseGreenTimings_BOOL :
	ARRAY [E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4] OF BOOL;
END_TYPE