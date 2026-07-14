
(* ============================================================ *)
(* POU/FB/DUT/GVL: F_GetWeightForVehicleType *)
(* Device/PLC Logic/Application/03_POUs/0_FUNCTION *)
(* ============================================================ *)
(* Retrieves the normative weight equivalent for a given vehicle type. *)
(* F_GetWeightForVehicleType(eType) = Weight *)
FUNCTION F_GetWeightForVehicleType : LREAL
VAR_INPUT
    ineType : E_VehicleType; // The classified type of the vehicle.
END_VAR

(*
	Calculation Strategy:
	Maps discrete vehicle classifications to continuous weight values 
	for use in adaptive traffic load calculations.
*)

(* --- Implementation F_GetWeightForVehicleType --- *)
CASE ineType OF
    E_VehicleType._01_Motorcycle:   F_GetWeightForVehicleType := 0.5; // Motorcycle
    E_VehicleType._02_Car:          F_GetWeightForVehicleType := 1.0; // Passenger Car
    E_VehicleType._03_Truck:        F_GetWeightForVehicleType := 2.0; // Truck
    E_VehicleType._04_SemiTruck:    F_GetWeightForVehicleType := 3.0; // Semi-Trailer
    E_VehicleType._05_RoadTrain:    F_GetWeightForVehicleType := 4.0; // Road Train
ELSE
    F_GetWeightForVehicleType := 0.0; // Absent or unknown
END_CASE

(*
	Technical Passport:
	Pure mapping function. Standardizes load equivalent factors.
*)