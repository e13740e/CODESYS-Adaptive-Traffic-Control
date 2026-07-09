
(* ============================================================ *)
(* POU/FB/DUT/GVL: T_aeRightLaneStatesAdaptPhases_ENUM *)
(* Device/PLC Logic/Application/01_DUTs/00_General/TypeAlias/Phases *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: T_aeRightLaneStatesAdaptPhases_ENUM
	
	PURPOSE:
	Alias for an array representing the states of right lanes,
	mapped by adaptive traffic phase.
==================================================================== *)
TYPE T_aeRightLaneStatesAdaptPhases_ENUM :
	ARRAY [E_AdaptiveTrafficPhase.F2_3..E_AdaptiveTrafficPhase.F4_1] OF E_RightLaneState;
END_TYPE