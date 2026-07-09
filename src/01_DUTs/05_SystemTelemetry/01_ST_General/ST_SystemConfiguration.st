
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_SystemConfiguration *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/01_ST_General *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_SystemConfiguration
	
	PURPOSE:
	The master root configuration structure for the entire traffic control system.
	
	This monolithic structure acts as the single source of truth for the intersection's 
	operating parameters. It aggregates all sub-configurations: static traffic phases, 
	pedestrian crossings, adaptive logic heuristics, and global system fault timeouts. 
	It is heavily utilized by both the HMI/SettingsManager (for reading/writing user edits) 
	and the main execution controllers (for reading active operating constraints).
==================================================================== *)
TYPE ST_SystemConfiguration :
STRUCT
    stStaticTrPhases	: ST_StaticTrPhasesGroupConfig;
    stPedPhases			: ST_PedCrossingsGroupConfig;
    stAdaptiveLogic		: ST_GeneralAdaptiveLogicConfig;
    tWaitTimeAfterFault	: TIME;
END_STRUCT
END_TYPE