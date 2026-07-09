
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_PedestrianCrossing *)
(* Device/PLC Logic/Application/01_DUTs/00_General *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_PedestrianCrossing
	
	PURPOSE:
	Provides unique, named identifiers for each of the four
	pedestrian crossings at the intersection (from Nr1 to Nr4).
	
	APPLICATION:
	Is a key index for all arrays managing pedestrian
	phases: request arrays, button LED states, references
	to traffic light objects and time schedules.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_PedestrianCrossing :
(
    Nr1, // Crossing #1p
    Nr2, // Crossing #2p
    Nr3, // Crossing #3p
    Nr4  // Crossing #4p
) := Nr1;
END_TYPE