
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_VehicleType *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/01_DUTs_ *)
(* ============================================================ *)
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_VehicleType :
(
    NONE			:= 0,	// Empty array cell
    _01_Motorcycle	:= 1,	// 0.5 PCU
    _02_Car			:= 2,	// 1.0 PCU
    _03_Truck		:= 3,	// 2.0 PCU
    _04_SemiTruck	:= 4,	// 3.0 PCU
    _05_RoadTrain	:= 5	// 4.0 PCU
);
END_TYPE