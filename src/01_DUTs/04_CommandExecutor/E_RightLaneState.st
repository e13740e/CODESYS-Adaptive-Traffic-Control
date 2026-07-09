
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_RightLaneState *)
(* Device/PLC Logic/Application/01_DUTs/04_CommandExecutor *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_RightLaneState
	
	PURPOSE:
	Defines the set of states for the finite state machine that controls
	the adaptive traffic phase F2_3 (lane #6).
	
	APPLICATION:
	Used internally by the Adaptive Traffic Phase Manager to implement
	the logic of synchronous start with phase F2 and conditional
	extension for the duration of phase F3.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_RightLaneState :
	(
		Waiting,				// Passive waiting state. Adaptive phase F2-3 is inactive and waiting for main phase F2 to start.
		ActiveSyncStaticPhase,	// First active state. Phase F2-3 operates synchronously and in parallel with main phase F2.
		ExtendedSyncStaticPhase	// Second active state (extension). Phase F2-3 continues to operate in parallel with the next main phase F3.
	) := Waiting;
END_TYPE