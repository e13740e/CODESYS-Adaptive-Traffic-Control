
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_PedPhaseToStaticPhaseBindingConfig *)
(* Device/PLC Logic/Application/01_DUTs/04_CommandExecutor *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_PedPhaseToStaticPhaseBindingConfig
	
	PURPOSE:
	Configuration of binding a pedestrian phase to a static traffic phase.
==================================================================== *)
TYPE ST_PedPhaseToStaticPhaseBindingConfig :
STRUCT
	ePermittingTrPhase : E_StaticTrafficPhase;	// ID of the traffic phase during which THIS pedestrian crossing is PERMITTED to start.
END_STRUCT
END_TYPE