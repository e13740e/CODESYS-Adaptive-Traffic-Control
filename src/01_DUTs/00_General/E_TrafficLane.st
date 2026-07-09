
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_TrafficLane *)
(* Device/PLC Logic/Application/01_DUTs/00_General *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_TrafficLane
	
	PURPOSE:
	Provides unique, named identifiers for each traffic
	lane (from Nr1 to Nr10).
	
	APPLICATION:
	Serves as the main index for all arrays storing data
	specific to lanes (induction loop states, queue weights,
	references to traffic light objects). Ensures type safety
	and self-documentation of the code.
==================================================================== *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_TrafficLane :
	(
		Nr1,
		Nr2,
		Nr3,
		Nr4,
		Nr5, 
		Nr6,
		Nr7,
		Nr8,
		Nr9,
		Nr10
	) := Nr1;
END_TYPE