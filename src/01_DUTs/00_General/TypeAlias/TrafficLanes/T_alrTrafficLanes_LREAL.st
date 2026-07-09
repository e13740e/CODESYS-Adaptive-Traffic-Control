
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_alrTrafficLanes_LREAL *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/TrafficLanes *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_alrTrafficLanes_LREAL
	
	PURPOSE:
	Alias for an array of LREAL values, mapped by traffic lane.
==================================================================== *)
TYPE T_alrTrafficLanes_LREAL :
	ARRAY[E_TrafficLane.Nr1..E_TrafficLane.Nr10] OF LREAL;
END_TYPE