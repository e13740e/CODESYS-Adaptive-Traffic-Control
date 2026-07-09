
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_StaticTrafficPhase *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_StaticTrafficPhase
	
	PURPOSE:
	Provides unique, named identifiers for each of the four main,
	mutually exclusive traffic phases that make up the basic
	intersection cycle.
	
	APPLICATION:
	Serves as a key identifier for controlling the logic of the entire
	intersection: selecting time settings, determining lane composition,
	and switching states in phase managers.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_StaticTrafficPhase :
	(
		F1 := 0, // Phase F1: Allows main forward movement on road DK22. Includes lanes #2 and #4.
		F2 := 1, // Phase F2: Allows left turn from road DK22 to road DK25. Includes lanes #3 and #5.
		F3 := 2, // Phase F3: Allows main forward movement on road DK25. Includes lanes #7 and #9.
		F4 := 3	 // Phase F4: Allows left turn from road DK25 to road DK22. Includes lanes #8 and #10.
	) INT := F1;
END_TYPE