
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_1120_AutoRequestsForPedGreenPhases *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_1000_DataProvider *)
(* ============================================================ *)
(* =================================================================
   Functional Block: FB_1120_AutoRequestsForPedGreenPhases
   
   PURPOSE:
   Centralized processing of all system (non-button) requests
   for pedestrian phase activation.
   
   WHY IT EXISTS (ARCHITECTURAL DECISION):
   This block encapsulates the automation logic, separating it from
   physical button processing. It combines two independent sources
   of forced calls (daily schedule and manual dispatcher control)
   into a single unified command stream. It also provides a
   separate information signal for the HMI, allowing to clearly
   distinguish the reason for automatic activation.
   ================================================================= *)
FUNCTION_BLOCK FB_1120_AutoRequestsForPedGreenPhases
VAR_INPUT
    intodSysTime 			: TOD;								(* Current system time. Input parameter for checking compliance with the daily schedule. *)	
END_VAR
VAR_OUTPUT
	qaxAutoRequestActivated	: T_axPedestrianCrossings_BOOL;		(* Final, aggregated forced call flag for each crossing.
																   This signal is intended for the system's internal logic.
																   It becomes TRUE if there is a request from at least one source (schedule OR dispatcher). *)																							
	qaxScheduleRequest		: T_axPedestrianCrossings_BOOL;		(* Clean information flag showing the state of schedule-only operation.
																   This signal is intended for external systems (HMI, logging) so the operator can clearly 
																   see the reason for automatic activation, ignoring manual control. *)
END_VAR
VAR
    _ePedCrossingIter		: E_PedestrianCrossing;				// Iterator for sequential processing of all pedestrian crossings.
END_VAR

(* --- Implementation FB_1120_AutoRequestsForPedGreenPhases --- *)
FOR _ePedCrossingIter := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO	// We process each pedestrian crossing individually to ensure the independence of their logic.

    qaxScheduleRequest[_ePedCrossingIter] := M10_ScheduleRequest(inmePedCrossing  := _ePedCrossingIter, inmtodTime := intodSysTime);	// First, we determine the clean state of schedule operation.
																																		// WHY: This result is needed both for the final aggregated signal and for a separate information output to the HMI.

	IF GVL_SystemConfiguration.gstConfiguration.stPedPhases.axDispatcherManualAutoRequestOn[_ePedCrossingIter] OR qaxScheduleRequest[_ePedCrossingIter] THEN	// Aggregation logic. Forming the final command signal.
																																								// WHY: Manual dispatcher control has higher priority and must trigger regardless of the schedule.
		qaxAutoRequestActivated[_ePedCrossingIter] := TRUE;																														// The "OR" operator perfectly implements this logic: the call is active if there is a dispatcher command OR if it is currently schedule time.
	ELSE
		qaxAutoRequestActivated[_ePedCrossingIter] := FALSE;
	END_IF
END_FOR

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M10_ScheduleRequest *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_1000_DataProvider/FB_1120_AutoRequestsForPedGreenPhases *)
(* ------------------------------------------------------------ *)
METHOD PRIVATE M10_ScheduleRequest : BOOL						// Helper method for checking schedule activation conditions.
VAR_INPUT	
    inmePedCrossing	: E_PedestrianCrossing;						// Crossing identifier for which the check is performed.
    inmtodTime 		: TOD;										// Time to be compared with the schedule.
END_VAR
VAR
    mstSchedule		: ST_AutoActivationPedGreenPhaseBySchedule;	// Local variable for temporary storage of schedule settings. Copying the structure from GVL to a local variable for readability, avoiding repeating the long path to GVL.
	mxIsTimeMatch	: BOOL;										// Intermediate flag for time window match result.
END_VAR

(* --- Implementation M10_ScheduleRequest --- *)
mstSchedule := GVL_SystemConfiguration.gstConfiguration.stPedPhases.astAutoRequestBySchedule[inmePedCrossing];	// Getting configuration for a specific crossing from the global repository.

															// Checking if the current time falls within the specified time window.
IF mstSchedule.todStartTime < mstSchedule.todEndTime THEN		// Scenario 1: Normal daytime schedule (e.g., 08:00 to 20:00).
	mxIsTimeMatch := (inmtodTime >= mstSchedule.todStartTime) AND (inmtodTime < mstSchedule.todEndTime);

ELSIF mstSchedule.todStartTime > mstSchedule.todEndTime THEN	// Scenario 2: Overnight schedule crossing midnight (e.g., 20:00 to 08:00).
	mxIsTimeMatch := (inmtodTime >= mstSchedule.todStartTime) OR (inmtodTime < mstSchedule.todEndTime);

ELSE															// Scenario 3: Start time equals end time (0 duration).
	mxIsTimeMatch := FALSE;											
END_IF

IF mstSchedule.xModeOn AND mxIsTimeMatch THEN					// Final check: the mode must be enabled AND the time must match.
    M10_ScheduleRequest := TRUE;
ELSE
    M10_ScheduleRequest := FALSE;
END_IF