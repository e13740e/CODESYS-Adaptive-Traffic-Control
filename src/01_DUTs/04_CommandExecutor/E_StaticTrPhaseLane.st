
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_StaticTrPhaseLane *)
(* Device/PLC Logic/Application/01_DUTs/04_CommandExecutor *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_StaticTrPhaseLane
	
	PURPOSE:
	Provides named indices for accessing elements of an array that
	stores the lane composition in the static phase configuration.
	
	APPLICATION:
	Used as an index type in the static phase configuration structure to
	assign meaningful names (First, Second). This improves code
	readability and reliability.
==================================================================== *)

{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_StaticTrPhaseLane :
(
	First,			// Identifier for the first lane in the phase composition.
	Second			// Identifier for the second lane in the phase composition.
);
END_TYPE