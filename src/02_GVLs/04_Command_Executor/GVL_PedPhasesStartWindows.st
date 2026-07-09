
(* ============================================================ *)
(* POU/FB/DUT/GVL: GVL_PedPhasesStartWindows *)
(* Device/PLC Logic/Application/02_GVLs/04_Command_Executor *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: GVL_PedPhasesStartWindows
	
	PURPOSE:
	Global configuration list defining the synchronization windows for 
	pedestrian phases.
	
	This lookup table maps each pedestrian crossing to its corresponding 
	permitting static traffic phase. It dictates exactly when it is safe 
	for a specific pedestrian phase to begin its green sequence, ensuring 
	pedestrian safety against vehicular traffic.
==================================================================== *)
{attribute 'qualified_only'}
VAR_GLOBAL
														(* Table defining during which static phase each pedestrian phase can start. *)
    gastPedPhaseToStaticTrPhaseBinding : ARRAY[E_PedestrianCrossing.Nr1 .. E_PedestrianCrossing.Nr4] OF ST_PedPhaseToStaticPhaseBindingConfig :=
    [
        (ePermittingTrPhase := E_StaticTrafficPhase.F3), // For crossing Nr1 (1p), permitting phase is F3
        (ePermittingTrPhase := E_StaticTrafficPhase.F3), // For crossing Nr2 (2p), permitting phase is F3
        (ePermittingTrPhase := E_StaticTrafficPhase.F1), // For crossing Nr3 (3p), permitting phase is F1
        (ePermittingTrPhase := E_StaticTrafficPhase.F1)  // For crossing Nr4 (4p), permitting phase is F1
    ];
END_VAR