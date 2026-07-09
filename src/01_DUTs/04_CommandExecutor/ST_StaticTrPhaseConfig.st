
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_StaticTrPhaseConfig *)
(* Device/PLC Logic/Application/01_DUTs/04_CommandExecutor *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_StaticTrPhaseConfig
	
	PURPOSE:
	Describes the composition of a single static traffic phase, specifying
	exactly which traffic lanes are activated during its operation.
	
	APPLICATION:
	An array of instances of this structure (in GVL) forms a complete
	"phase -> lanes" configuration map for the entire intersection.
==================================================================== *)
TYPE ST_StaticTrPhaseConfig :
	STRUCT
		aeLanes : ARRAY[E_StaticTrPhaseLane.First..E_StaticTrPhaseLane.Second] OF E_TrafficLane; (* Array storing the identifiers of two traffic lanes that belong to this phase.
																									Indexed by the E_StaticTrPhaseLane enumeration to improve code readability and safety. *)
	END_STRUCT
END_TYPE