
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_PedCrossingsGroupConfig *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/01_ST_General *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_PedCrossingsGroupConfig
	
	PURPOSE:
	A configuration structure that aggregates all settings related to the pedestrian 
	crossing network.
	
	This object centralizes the operational parameters for every pedestrian crossing 
	in the intersection. It includes the physical light timings, schedules for 
	automated green phase activation, and manual dispatcher override flags. It is 
	read by the Pedestrian Traffic Manager to sequence pedestrian flows safely.
==================================================================== *)
TYPE ST_PedCrossingsGroupConfig :
STRUCT
    astPedTimings 					: ARRAY[E_PedestrianCrossing.Nr1..E_PedestrianCrossing.Nr4] OF ST_PedPhaseLightGreenTimeParams;
    astAutoRequestBySchedule		: ARRAY[E_PedestrianCrossing.Nr1..E_PedestrianCrossing.Nr4] OF ST_AutoActivationPedGreenPhaseBySchedule;
    axDispatcherManualAutoRequestOn	: T_axPedestrianCrossings_BOOL;
END_STRUCT
END_TYPE