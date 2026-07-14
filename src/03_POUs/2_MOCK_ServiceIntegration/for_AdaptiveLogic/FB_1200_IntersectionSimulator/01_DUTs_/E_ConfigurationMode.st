
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_ConfigurationMode *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/01_DUTs_ *)
(* ============================================================ *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_ConfigurationMode :
(
    DEFAULT := 0, // Take from GVL (constants)
    MANUAL  := 1  // Allow user input
);
END_TYPE