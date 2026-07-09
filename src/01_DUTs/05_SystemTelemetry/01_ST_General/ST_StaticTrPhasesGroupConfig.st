
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_StaticTrPhasesGroupConfig *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/01_ST_General *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_StaticTrPhasesGroupConfig
	
	PURPOSE:
	A configuration structure that defines the complete timing profiles for all 
	static traffic phases.
	
	It organizes the baseline traffic light sequences (green, yellow, red, blink) 
	and pairs them with two levels of green extension coefficients (Standard and 
	Maximum). This serves as the foundational timing matrix that the adaptive logic 
	uses to stretch or shrink phase durations according to real-time vehicle density.
==================================================================== *)
TYPE ST_StaticTrPhasesGroupConfig :
STRUCT
    astTimings : ARRAY[E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4] OF ST_TrPhaseTrafficLightTimeParams;
    astGreenExtensionCoeff :    ARRAY[E_StaticTrafficPhase.F1..E_StaticTrafficPhase.F4] 
							 		OF ARRAY[E_StaticTrPhaseGreenExtensionCoefficient.Standard..E_StaticTrPhaseGreenExtensionCoefficient.Maximum]
						   	 			OF ST_StaticTrPhaseGreenExtCoeffParams;
END_STRUCT
END_TYPE