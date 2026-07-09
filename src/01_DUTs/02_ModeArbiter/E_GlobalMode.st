
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_GlobalMode *)
(* Device/PLC Logic/Application/01_DUTs/02_ModeArbiter *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_GlobalMode
	
	PURPOSE:
	Defines the set of all possible global states in which the intersection
	control system can operate. Each element represents a unique operational
	mode with its own priority.
	
	APPLICATION:
	Used by the block (FB_Mode_Arbiter) to issue the final decision on the
	current mode. Other blocks (e.g., FB_AdaptiveLogic) analyze a variable
	of this type to adapt their behavior.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_GlobalMode :
(
	Normal,		// 0: Normal automatic mode
	Emergency,	// 1: Emergency mode (highest priority)
	Manual,		// 2: Manual/dispatcher control mode
	Priority,	// 3: Priority event mode (e.g., special transport)
	Night,		// 4: Night mode
	Test,		// 5: Test mode
	Service		// 6: Service maintenance mode
);
END_TYPE