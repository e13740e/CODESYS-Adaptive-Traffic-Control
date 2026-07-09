
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_StaticTrPhaseManagerState *)
(* Device/PLC Logic/Application/01_DUTs/04_CommandExecutor *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_StaticTrPhaseManagerState
	
	PURPOSE:
	Defines the set of basic states for the finite state machine that
	controls the operation of the main static phases manager.
	
	APPLICATION:
	An internal state variable in the phase manager takes one of these
	values, determining which logic block (waiting, normal operation,
	error, clearance) should be executed in the current cycle.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_StaticTrPhaseManagerState :
(
	Off,	// Waiting state. Manager is passive and waiting for an external command to start the phase cycle.
	On,		// Normal operation state. Manager sequentially activates traffic phases (F1->F2->F3->F4).
	Error,	// Fault state. Activated by an external signal. All normal logic is blocked, traffic lights enter flashing yellow mode.
	AllRed	// "Intersection clearance" state. Transitional state after exiting the fault state, providing a safe pause with all red signals before resuming normal operation.
);
END_TYPE