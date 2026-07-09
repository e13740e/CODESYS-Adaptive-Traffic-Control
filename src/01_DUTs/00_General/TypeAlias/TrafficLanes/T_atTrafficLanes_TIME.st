
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_atTrafficLanes_TIME *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/TrafficLanes *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_atTrafficLanes_TIME
	
	PURPOSE:
	Alias for an array of TIME values, mapped by traffic lane.
==================================================================== *)
TYPE T_atTrafficLanes_TIME :
	ARRAY[E_TrafficLane.Nr1..E_TrafficLane.Nr10] OF TIME;
END_TYPE