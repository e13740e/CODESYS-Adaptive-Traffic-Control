
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_afbTrafficLightsOnLanes_FB *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/TrafficLanes *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_afbTrafficLightsOnLanes_FB
	
	PURPOSE:
	Alias for an array of universal traffic light function blocks,
	mapped by traffic lane.
==================================================================== *)
TYPE T_afbTrafficLightsOnLanes_FB :
	ARRAY[E_TrafficLane.Nr1..E_TrafficLane.Nr10] OF FB_4111_UniversalTrTrafficLight;
END_TYPE