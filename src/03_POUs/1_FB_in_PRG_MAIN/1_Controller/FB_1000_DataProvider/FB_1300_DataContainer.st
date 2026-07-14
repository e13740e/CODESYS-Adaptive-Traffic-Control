
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_1300_DataContainer *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_1000_DataProvider *)
(* ============================================================ *)
(* =================================================================
   Functional Block: FB_1300_DataContainer
   
   PURPOSE:
   Acts as an internal, passive container that stores a standardized 
   set of input data for the current cycle.
   
   WHY IT EXISTS (ARCHITECTURAL DECISION):
   It serves as a single, stable interface for transferring data 
   to the rest of the system. By copying data into this container 
   once per cycle, it ensures data consistency across all subsequent 
   logic blocks and hides the implementation details of the data source.
   ================================================================= *)
FUNCTION_BLOCK FB_1300_DataContainer
VAR_INPUT
	instIntersectionStateDataReport : ST_CrossingStateReport; 			// Inputs for filling the container. Incoming data packet containing the current state of the intersection (from sensors/simulator).
END_VAR
VAR_OUTPUT
	qstIntersectionStateDataReport 	: ST_CrossingStateReport; 			// Outputs for reading data. Stable output data packet providing the intersection state to the rest of the system.
END_VAR

(* --- Implementation FB_1300_DataContainer --- *)
qstIntersectionStateDataReport := instIntersectionStateDataReport;		// This block is exclusively an abstract connector.