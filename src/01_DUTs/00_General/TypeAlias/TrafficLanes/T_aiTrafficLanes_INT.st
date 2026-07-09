
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aiTrafficLanes_INT *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/TrafficLanes *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aiTrafficLanes_INT
	
	PURPOSE:
	Alias for an array of INT values, mapped by traffic lane.
==================================================================== *)
TYPE T_aiTrafficLanes_INT :
	ARRAY [E_TrafficLane.Nr1..E_TrafficLane.Nr10] OF INT;
END_TYPE