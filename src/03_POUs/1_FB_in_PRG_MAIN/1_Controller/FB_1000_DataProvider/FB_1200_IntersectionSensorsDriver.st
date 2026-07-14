
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_1200_IntersectionSensorsDriver *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_1000_DataProvider *)
(* ============================================================ *)
(* =================================================================
   Functional Block: FB_1200_IntersectionSensorsDriver
   
   PURPOSE:
   Implementation of the Hardware Abstraction Layer.
   This block encapsulates all low-level logic for interacting with
   real physical equipment: induction loops and the external
   video analytics system.
   
   WHY IT EXISTS (ARCHITECTURAL DECISION):
   This block is the "real" alternative to the simulator
   (FB_IntersectionDataSimulator). Such separation allows
   developing and testing the entire high-level logic of the system
   without access to physical equipment, and then, on-site,
   simply replacing one block with another without changing the rest of the code.
   ================================================================= *)
FUNCTION_BLOCK FB_1200_IntersectionSensorsDriver
VAR_INPUT
    // Inputs from physical devices.
    // Variables bound to real PLC inputs (%IX0.0) and/or variables for data exchange via industrial
    // protocols (Modbus TCP, OPC UA) with the video analytics system will be declared here.
END_VAR
VAR_OUTPUT
    qaxInductionLoopsVehiclesOnLane	: T_axTrafficLanes_BOOL;			(* Final, processed array of induction loop states.
																		   Provides the rest of the system with a clean, standardized vehicle presence signal,
																		   already filtered from potential "bounce" and other interferences. *)	
    qalrLaneQueuesWeights			: T_alrTrafficLanes_LREAL;			(* Final, processed array of calculated queue "weights" for each lane.
																		   Provides standardized data on lane congestion, received and validated from the external video analytics system. *)	
    qalrRefObjectsWeights			: T_alrTestReferenceObjects_LREAL;	(* Final, processed array of "weights" of static reference objects.
																		   Provides data necessary for independent validation of the video analytics system's operability on the adaptive logic side. *)
	qxCameraSelfTestOK				: BOOL;								(* Generalized status flag of the video surveillance system. Signals the result of the system's self-test. *)
END_VAR

(* --- Implementation FB_1200_IntersectionSensorsDriver --- *)
/// 0000
