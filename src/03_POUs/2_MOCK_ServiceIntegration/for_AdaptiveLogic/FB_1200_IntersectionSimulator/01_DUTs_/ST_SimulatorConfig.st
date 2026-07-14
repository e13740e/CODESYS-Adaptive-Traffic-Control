
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_SimulatorConfig *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/01_DUTs_ *)
(* ============================================================ *)
(* =================================================================
   ST_SimulatorConfig

   PURPOSE:
   Structure for storing all configuration parameters
   for the self-sufficient simulator FB_IntersectionSimulator.
   ================================================================= *)
TYPE ST_SimulatorConfig :
STRUCT
	aiCameraCorrectnessChance	: ARRAY [E_ReferenceObject.Nr1..E_ReferenceObject.Nr8] OF INT;
	iSelfTestPassChance			: INT;
	alrRefObjectReferenceWeight	: T_alrTestReferenceObjects_LREAL;
END_STRUCT
END_TYPE

