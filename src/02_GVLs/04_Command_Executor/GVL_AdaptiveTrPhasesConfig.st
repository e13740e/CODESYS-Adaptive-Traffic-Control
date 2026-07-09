
(* ============================================================ *)
(* POU/FB/DUT/GVL: GVL_AdaptiveTrPhasesConfig *)
(* Device/PLC Logic/Application/02_GVLs/04_Command_Executor *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: GVL_AdaptiveTrPhasesConfig
	
	PURPOSE:
	Global configuration list defining the working conditions for adaptive 
	traffic phases.
	
	This structure defines the lifecycle constraints for each adaptive phase, 
	specifying which static phase triggers its start, which static phase allows 
	its extension, and which pedestrian crossing poses a conflict. It is critical 
	for collision avoidance and phase sequencing in the Command Executor.
==================================================================== *)
{attribute 'qualified_only'}
VAR_GLOBAL
																	(* Array storing the full configuration for each adaptive phase.
																	   Indexed by the ID of the adaptive phase itself. *)
    gastPhaseWorkingConditions : ARRAY[E_AdaptiveTrafficPhase.F2_3..E_AdaptiveTrafficPhase.F4_1] OF ST_AdaptiveTrPhaseConditionsConfig :=
	[
																	(* Configuration for phase F2_3 *)
		( 
			eStaticTrPhaseForStart 		:= E_StaticTrafficPhase.F2,
			eStaticTrPhaseForExtension 	:= E_StaticTrafficPhase.F3,
			eConflictingPedCrossing 	:= E_PedestrianCrossing.Nr1
		),
		
																	(* Configuration for phase F4_1 *)
		(
			eStaticTrPhaseForStart 		:= E_StaticTrafficPhase.F4,
			eStaticTrPhaseForExtension 	:= E_StaticTrafficPhase.F1,
			eConflictingPedCrossing		:= E_PedestrianCrossing.Nr4
		)
	];
END_VAR