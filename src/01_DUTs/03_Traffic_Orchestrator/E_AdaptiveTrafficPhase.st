
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_AdaptiveTrafficPhase *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_AdaptiveTrafficPhase
	
	PURPOSE:
	Provides unique, named identifiers for additional traffic phases
	that operate in parallel with the main (static) traffic phases.
	
	Their logic includes:
	- Synchronous start with the corresponding "starting" main (static)
	traffic phase (first digit in the index).
	- Conditional extension for the duration of the next main (static)
	traffic phase (second digit in the index), which is blocked by an
	active request from a conflicting pedestrian crossing.
	
	APPLICATION:
	Used in the adaptive traffic phase manager to identify and
	control the logic for individual right-turn lanes.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_AdaptiveTrafficPhase :
	(
		F2_3,	// Adaptive phase F2_3: Controls right-turn lane #6. Starts synchronously with main phase F2, with possibility of extension during phase F3.
		F4_1	// Adaptive phase F4_1: Controls right-turn lane #1. Starts synchronously with main phase F4, with possibility of extension during phase F1.
	);
END_TYPE