
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_1000_DataProvider *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_1000_DataProvider *)
(* ============================================================ *)
(* =================================================================
   Functional Block: Data Provider
   
   PURPOSE:
   Serves as a single entry point for all "raw" data and system signals.
   Abstracts the data source (simulator/real sensors) and generates
   centralized signals (time, blinking).
   
   WHY IT EXISTS (ARCHITECTURAL DECISION):
   Encapsulates all input data preparation logic in one place.
   This allows the rest of the system to work with a clean, standardized
   data set, independent of the details of their acquisition. Replacing
   the simulator with a real driver happens only here.
   ================================================================= *)
FUNCTION_BLOCK FB_1000_DataProvider
VAR_OUTPUT
	qtodCurrentLocalTime		: TOD;								// Current local system time.
	qdtCurrentLocalDate			: DATE;								// Current local date.
	qeCurrentDayOfWeek			: E_DaysOfWeek;						// Current day of the week.
    qaxTicksPackage				: T_axTickPacket_BOOL;				// Array to store results. Ideal for compact transmission.
	qaxPedCrossingsAutoRequest	: T_axPedestrianCrossings_BOOL;		// Aggregated request flag from the automation system (schedule OR manual call); for control logic.
    qaxScheduleRequest			: T_axPedestrianCrossings_BOOL;		// Clean schedule operation flag; for visualization (HMI).
END_VAR
VAR
	_fbTimeSync 		: FB_1100_TimeSync;
    
	_fbDataSource		: FB_1200_IntersectionDataSimulator;	(* Active source of intersection state data. 
																   To switch to real equipment, it is enough to change only the type of this variable 
																   from FB_IntersectionDataSimulator to FB_IntersectionSensorsDriver. *)			
    
	_fbDataContainer	: FB_1300_DataContainer;				(* Internal passive container that stores a standardized data set for the current cycle. 
																   Serves as a single, stable interface for transferring data to the rest of the system, 
																   hiding the implementation details of their source (_fbDataSource). *)
END_VAR

(* --- Implementation FB_1000_DataProvider --- *)
_fbDataSource();											// Step 1: Update data from the active source (simulator or real sensors).

															// Step 2: Fill the standardized data container.
															// This is the only point where copying occurs. The rest of the system will work with the already stable copy of data from _fbDataContainer.
_fbDataContainer(instIntersectionStateDataReport := _fbDataSource.qstIntersectionStateDataReport);
			
_fbTimeSync(												// Step 3: Call the block generating system signals.
	qaxTicksPackage				=> qaxTicksPackage,
	qtodCurrentLocalTime		=> qtodCurrentLocalTime,
	qdtCurrentLocalDate			=> qdtCurrentLocalDate,
	qeCurrentDayOfWeek			=> qeCurrentDayOfWeek,	
	qaxPedCrossingsAutoRequest	=> qaxPedCrossingsAutoRequest,
	qaxScheduleRequest			=> qaxScheduleRequest
);

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M10_ExportData *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_1000_DataProvider/FB_1000_DataProvider *)
(* ------------------------------------------------------------ *)
// Public method providing safe "read-only" access to the internal data container.
// Using REFERENCE TO instead of POINTER is a more modern and safer way to grant access to objects.
METHOD M10_ExportData : REFERENCE TO FB_1300_DataContainer

(* --- Implementation M10_ExportData --- *)
M10_ExportData REF= _fbDataContainer;		// Return a reference to our private container instance.