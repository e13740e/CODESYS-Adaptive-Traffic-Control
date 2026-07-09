
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_axTrafficLanes_BOOL *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/TrafficLanes *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_axTrafficLanes_BOOL
	
	PURPOSE:
	Alias for an array of BOOL values, mapped by traffic lane.
==================================================================== *)
TYPE T_axTrafficLanes_BOOL :
	ARRAY[E_TrafficLane.Nr1..E_TrafficLane.Nr10] OF BOOL;
END_TYPE