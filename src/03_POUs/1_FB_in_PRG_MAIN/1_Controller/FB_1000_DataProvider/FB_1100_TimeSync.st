
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_1100_TimeSync *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_1000_DataProvider *)
(* ============================================================ *)
(* =================================================================
   Functional Block: FB_1100_TimeSync
   
   PURPOSE:
   Responsible for generating cyclic system ticks (e.g., 1Hz, 10Hz) 
   and synchronizing the local time, date, and day of the week 
   using the PLC's internal real-time clock (RTC). It also handles
   automatic requests for pedestrian green phases based on the schedule.
   
   WHY IT EXISTS (ARCHITECTURAL DECISION):
   Centralizes time management and cyclic signal generation. Instead of 
   having different parts of the system read the RTC or manage their own 
   timers, they all receive a synchronized "tick package" and current time 
   from this block, ensuring all modules operate on the exact same timeline 
   during a scan cycle.
   ================================================================= *)
FUNCTION_BLOCK FB_1100_TimeSync
VAR_OUTPUT	    			
	qtodCurrentLocalTime		: TOD;
	qdtCurrentLocalDate			: DATE;
	qsCurrentDayOfWeek			: STRING;
	qeCurrentDayOfWeek			: E_DaysOfWeek;
	
    qaxTicksPackage					: T_axTickPacket_BOOL;				// Array to store results. Ideal for compact transmission.
	qaxPedCrossingsAutoRequest		: T_axPedestrianCrossings_BOOL;		// Aggregated request flag from the automation system (schedule OR manual call); for control logic.
    qaxScheduleRequest				: T_axPedestrianCrossings_BOOL;		// Clean schedule operation flag; for visualization (HMI).
END_VAR	
VAR	    				
    _afbTickGenerator					: ARRAY [E_Tick._1Hz500ms..E_Tick._10Hz50ms] OF FB_1110_TickGenerator;	// Array of generator instances. Ideal for calling in a loop.
    _fbAutoRequestsForPedGreenPhases	: FB_1120_AutoRequestsForPedGreenPhases;								// Block encapsulating the logic of automatic calls (by schedule and from the dispatcher).
    _eTickIter							: E_Tick;																// Iterator for the loop.
END_VAR

(* --- Implementation FB_1100_TimeSync --- *)
M10_TickGenerator();
M20_GetCurrentTimeDateDay();
M30_PedPhasesAutoRequests();

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M10_TickGenerator *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_1000_DataProvider/FB_1100_TimeSync *)
(* ------------------------------------------------------------ *)
METHOD PRIVATE M10_TickGenerator

(* --- Implementation M10_TickGenerator --- *)
															// --- Calling generators and collecting results into an intermediate array ---
FOR _eTickIter := E_Tick._1Hz500ms TO E_Tick._10Hz50ms DO
															
		_afbTickGenerator[_eTickIter](										// We call each generator
				inxEnabled := TRUE, 
				intInterval := GVL_BlinkConfig.gatIntervals[_eTickIter] 	// <-- We will need to create this GVL
			);														
			
	qaxTicksPackage[_eTickIter] := _afbTickGenerator[_eTickIter].qxTickState;	// We collect the result of work into the array
END_FOR

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M20_GetCurrentTimeDateDay *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_1000_DataProvider/FB_1100_TimeSync *)
(* ------------------------------------------------------------ *)
METHOD PRIVATE M20_GetCurrentTimeDateDay
VAR
    mdwUnixTime				: DWORD;
    mdwRTCResult			: DWORD;
    mstLocalTime			: SYSTIMEDATE;
    
    mudiTotalMilliseconds	: UDINT;		// For TOD calculation
    mstTempDateOnly			: SYSTIMEDATE;	// For DATE calculation
    mdwDateTimestamp		: DWORD;		// For DATE calculation
	miCurrentDayOfWeek		: INT;
END_VAR

(* --- Implementation M20_GetCurrentTimeDateDay --- *)
															// 1. Getting current time from PLC clock in Unix Timestamp format
															// (number of seconds elapsed since 01.01.1970 UTC).
mdwUnixTime := SysTimeRtcGet(pResult := mdwRTCResult);
IF mdwRTCResult <> 0 THEN RETURN; END_IF; 					// If clock is unavailable, exit

															// 2. Adjusting time to our time zone.
															// We simply add the offset in seconds to the total number of seconds.
mdwUnixTime := mdwUnixTime + (TIME_TO_DWORD(GVL_CONST.ctTIME_ZONE_OFFSET_UTC)/1000);

															// 3. "Unpacking" the adjusted Unix-time into a convenient SYSTIMEDATE structure.
															// Now we have individual components: year, month, day, hour, etc.
SysTimeRtcConvertUtcToDate(dwTimestampUtc := mdwUnixTime, pDate := mstLocalTime);

															// --- 4. Forming outputs for the parent block ---

															// 4.1. TOD (Time Of Day) calculation
															// TOD type internally stores the number of milliseconds since midnight.
															// We calculate this total number from the individual components.
mudiTotalMilliseconds := WORD_TO_UDINT(mstLocalTime.wHour) * 3600000 + 	// Hours in ms
                        WORD_TO_UDINT(mstLocalTime.wMinute) * 60000 +  	// Minutes in ms
                        WORD_TO_UDINT(mstLocalTime.wSecond) * 1000 +   	// Seconds in ms
                        WORD_TO_UDINT(mstLocalTime.wMilliseconds);     	// Milliseconds
						
															// Converting the total number of milliseconds to TOD type and writing to the "parent's" output variable.
qtodCurrentLocalTime := UDINT_TO_TOD(mudiTotalMilliseconds);


															// 4.2. DATE calculation
															// DATE type internally stores the number of seconds since 1970-01-01, but without the time of day.
															// To get this value, we create a temporary copy of our structure...
mstTempDateOnly := mstLocalTime;
															// ...reset the time in it...
mstTempDateOnly.wHour := 0;
mstTempDateOnly.wMinute := 0;
mstTempDateOnly.wSecond := 0;
mstTempDateOnly.wMilliseconds := 0;
															// ...and "pack" it back into a Unix Timestamp.
SysTimeRtcConvertDateToUtc(pDate := mstTempDateOnly, pdwTimestampUtc := mdwDateTimestamp);

															// Now dwDateTimestamp contains the number of seconds exactly to the beginning of the current day.
															// Converting this value to DATE type and writing to the "parent's" output variable.
qdtCurrentLocalDate := DWORD_TO_DATE(mdwDateTimestamp);

															// 4.3. Getting the day of the week
															// The stLocalTime structure already contains a ready value for the day of the week (0=Sun, 1=Mon, ...).
															// We simply convert it to INT and write to the "parent's" output variable.
miCurrentDayOfWeek := WORD_TO_INT(mstLocalTime.wDayOfWeek);

CASE miCurrentDayOfWeek OF
	0: 	qeCurrentDayOfWeek := E_DaysOfWeek.Sunday;
		qsCurrentDayOfWeek := 'Sunday';
	1:	qeCurrentDayOfWeek := E_DaysOfWeek.Monday;
		qsCurrentDayOfWeek := 'Monday';
	2:	qeCurrentDayOfWeek := E_DaysOfWeek.Tuesday;
		qsCurrentDayOfWeek := 'Tuesday';
	3:	qeCurrentDayOfWeek := E_DaysOfWeek.Wednesday;
		qsCurrentDayOfWeek := 'Wednesday';
	4:	qeCurrentDayOfWeek := E_DaysOfWeek.Thursday;
		qsCurrentDayOfWeek := 'Thursday';
	5:	qeCurrentDayOfWeek := E_DaysOfWeek.Friday;
		qsCurrentDayOfWeek := 'Friday';
	6:	qeCurrentDayOfWeek := E_DaysOfWeek.Saturday;
		qsCurrentDayOfWeek := 'Saturday';
END_CASE

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M30_PedPhasesAutoRequests *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_1000_DataProvider/FB_1100_TimeSync *)
(* ------------------------------------------------------------ *)
METHOD PRIVATE M30_PedPhasesAutoRequests

(* --- Implementation M30_PedPhasesAutoRequests --- *)
_fbAutoRequestsForPedGreenPhases(							// We call the automatic calls manager, passing it the relevant local time.
    intodSysTime			:= qtodCurrentLocalTime,
    qaxAutoRequestActivated	=> qaxPedCrossingsAutoRequest,
    qaxScheduleRequest		=> qaxScheduleRequest
);