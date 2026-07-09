
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_AdaptiveTrPhaseConditionsConfig *)
(* Device/PLC Logic/Application/01_DUTs/04_CommandExecutor *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_AdaptiveTrPhaseConditionsConfig
	
	PURPOSE:
	Describes the complete configuration for a single adaptive phase.
==================================================================== *)
TYPE ST_AdaptiveTrPhaseConditionsConfig :
STRUCT
	eStaticTrPhaseForStart		: E_StaticTrafficPhase;	// ID of the static phase with which this adaptive phase starts synchronously.
	eStaticTrPhaseForExtension	: E_StaticTrafficPhase;	// ID of the static phase to which this adaptive phase can be extended.
	eConflictingPedCrossing		: E_PedestrianCrossing;	// ID of the pedestrian crossing whose request blocks the extension.
END_STRUCT
END_TYPE