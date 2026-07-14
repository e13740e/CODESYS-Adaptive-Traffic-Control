
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_1230_DataLogger *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_ *)
(* ============================================================ *)
(* ====================================================================
	POU/FB: FB_1240_DataLogger
	
	PURPOSE:
	Logs simulation data to a CSV file. It handles file creation,
	header writing, and appending periodic intersection data.
==================================================================== *)
FUNCTION_BLOCK FB_1230_DataLogger
VAR_INPUT
	inxLoggerOn						: BOOL;
	insSimulatorLoggingDataFileName	: STRING := '$$PlcLogic$$/_Simulation_Logger_.csv';
	inaxInductionLoopVehiclePresent	: T_axTrafficLanes_BOOL;
	inalrLaneQueueTrafficWeight		: T_alrTrafficLanes_LREAL;
	inalrRefObjectWeight			: T_alrTestReferenceObjects_LREAL;
	inxVideoSurveillanceSelfTestOK	: BOOL;
END_VAR

VAR_OUTPUT
	qxWriteOperationFailed	: BOOL;
	qdwErrorIdentifier		: DWORD;
END_VAR
VAR
    												// Internal variables, reset upon restart
	_pbyLoggingFilePointer	: POINTER TO BYTE;
	_bxHeaderChecked		: BOOL := FALSE;
													// --- New variables for uptime measurement ---
    _bxUptimeInitialized	: BOOL := FALSE; 			// Flag fixing the first cycle
    _udiStartTimeMs			: UDINT;         			// Stores the program start time
END_VAR

(* --- Implementation FB_1230_DataLogger --- *)
IF NOT inxLoggerOn THEN							// If the logger is disabled, reset the initialization flag so that upon next enable, the check occurs again.
    _bxHeaderChecked := FALSE;
    RETURN;
END_IF

qxWriteOperationFailed := FALSE;					// Reset error flags before each new write operation.
qdwErrorIdentifier := 0;
												// --- INITIALIZATION (executed once per logger session) ---
IF NOT _bxHeaderChecked THEN						// This block checks whether to create a header.
    _bxHeaderChecked := TRUE;     						// Set the flag immediately to not enter here again in this session.
    

    IF M10_CheckIfFileIsNew() THEN    				// Call the method to find out if the file is new.
        IF M20_CreateFile() THEN			// File is new or empty. We need to create and write the header. This operation is one full, atomic transaction.
            IF NOT M30_WriteHeader() THEN
                qxWriteOperationFailed := TRUE;		// Error writing the header
            END_IF
        ELSE
            qxWriteOperationFailed := TRUE;			// Error creating the file
        END_IF
    END_IF
    
    IF qxWriteOperationFailed THEN    		// If an error occurred during initialization, we won't try to write data in this cycle.
        RETURN;
    END_IF
END_IF
											// --- MAIN BODY (executed in every cycle while xEnable=TRUE) ---
IF NOT M40_AppendData() THEN					// This block always tries to append data to the end of the file.
    qxWriteOperationFailed := TRUE;    				// If the append method returned an error, set the flag.
END_IF

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M10_CheckIfFileIsNew *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_/FB_1230_DataLogger *)
(* ------------------------------------------------------------ *)
METHOD PRIVATE M10_CheckIfFileIsNew : BOOL
VAR
    mpCheckedFileHandle	: POINTER TO BYTE;
    mlwFileSizeBytes	: LWORD;
    mdwIgnoredErrorCode	: DWORD;
END_VAR

(* --- Implementation M10_CheckIfFileIsNew --- *)
mpCheckedFileHandle := SysFileOpen(insSimulatorLoggingDataFileName, SysFile.AM_READ, ADR(mdwIgnoredErrorCode));

IF mpCheckedFileHandle = 0 THEN
    M10_CheckIfFileIsNew := TRUE;
    RETURN;
END_IF

mlwFileSizeBytes := SysFileGetSizeByHandle(mpCheckedFileHandle, ADR(mdwIgnoredErrorCode));

SysFileClose(mpCheckedFileHandle);

IF mlwFileSizeBytes = 0 THEN
    M10_CheckIfFileIsNew := TRUE;
ELSE
    M10_CheckIfFileIsNew := FALSE;
END_IF

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M20_CreateFile *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_/FB_1230_DataLogger *)
(* ------------------------------------------------------------ *)
METHOD PRIVATE M20_CreateFile : BOOL

(* --- Implementation M20_CreateFile --- *)
																		// Opens the file for writing, which creates it if it doesn't exist
_pbyLoggingFilePointer := SysFileOpen(
							szFile	:= insSimulatorLoggingDataFileName,
							am		:= SysFile.AM_WRITE,
							pResult := ADR(qdwErrorIdentifier) );
							
IF _pbyLoggingFilePointer <> 0 THEN
    M20_CreateFile := TRUE;
ELSE
    M20_CreateFile := FALSE;
END_IF

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M30_WriteHeader *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_/FB_1230_DataLogger *)
(* ------------------------------------------------------------ *)
METHOD PRIVATE M30_WriteHeader : BOOL
VAR
    msHeaderPart1		: STRING(255); // First part, up to 255 chars
    msHeaderPart2		: STRING(255); // Second part, up to 255 chars
    mlwWrittenBytes1	: LWORD;
    mlwWrittenBytes2	: LWORD;
END_VAR

(* --- Implementation M30_WriteHeader --- *)
														// 1. Format two parts of the header
msHeaderPart1 := 'Timestamp_DT|Uptime_ms|Lane1_Present_BOOL|Lane1_Weight_LREAL|Lane2_Present_BOOL|Lane2_Weight_LREAL|Lane3_Present_BOOL|Lane3_Weight_LREAL|Lane4_Present_BOOL|Lane4_Weight_LREAL|Lane5_Present_BOOL|Lane5_Weight_LREAL|Lane6_Present_BOOL|Lane6_Weight_LREAL|Lan';
msHeaderPart2 := 'e7_Present_BOOL|Lane7_Weight_LREAL|Lane8_Present_BOOL|Lane8_Weight_LREAL|Lane9_Present_BOOL|Lane9_Weight_LREAL|Lane10_Present_BOOL|Lane10_Weight_LREAL|Cam1_LREAL|Cam2_LREAL|Cam3_LREAL|Cam4_LREAL|Cam5_LREAL|Cam6_LREAL|Cam7_LREAL|Cam8_LREAL|SelfOK_BOOL$r$n';

mlwWrittenBytes1 := SysFileWrite(						// 2. Write the first part
						hFile		:=	_pbyLoggingFilePointer,
						pbyBuffer	:=	ADR(msHeaderPart1),
						ulSize		:=	INT_TO_LWORD(LEN(msHeaderPart1)),
						pResult		:=	ADR(qdwErrorIdentifier)	);

IF qdwErrorIdentifier = 0 THEN							// 3. Check for errors, and write the second part
    mlwWrittenBytes2 := SysFileWrite(
							hFile		:=	_pbyLoggingFilePointer,
							pbyBuffer	:=	ADR(msHeaderPart2),
							ulSize		:=	INT_TO_LWORD(LEN(msHeaderPart2)),
							pResult		:=	ADR(qdwErrorIdentifier)	);  
END_IF

SysFileClose(hFile := _pbyLoggingFilePointer);			// 4. Close the file

IF qdwErrorIdentifier = 0 THEN							// 5. Return the result
    M30_WriteHeader := TRUE;
ELSE
    M30_WriteHeader := FALSE;
END_IF

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M40_AppendData *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_/FB_1230_DataLogger *)
(* ------------------------------------------------------------ *)
METHOD PRIVATE M40_AppendData : BOOL
VAR
    msDataRow			: STRING(2047);
    m_lwWrittenBytes	: LWORD;
END_VAR

(* --- Implementation M40_AppendData --- *)
										// Open for appending
_pbyLoggingFilePointer := SysFileOpen(
							szFile	:=	insSimulatorLoggingDataFileName,
							am		:= SysFile.AM_APPEND_PLUS,
							pResult	:=	ADR(qdwErrorIdentifier));

IF _pbyLoggingFilePointer = 0 THEN
    M40_AppendData := FALSE;
    RETURN;
END_IF
										// Format and write
msDataRow := M50_FormatDataRow();
m_lwWrittenBytes := SysFileWrite(
						hFile 		:=	_pbyLoggingFilePointer,
						pbyBuffer	:=	ADR(msDataRow),
						ulSize 		:=	INT_TO_LWORD(LEN(msDataRow)),
						pResult 	:=	ADR(qdwErrorIdentifier)	);

SysFileClose(hFile := _pbyLoggingFilePointer);

IF qdwErrorIdentifier = 0 THEN
    M40_AppendData := TRUE;
ELSE
    M40_AppendData := FALSE;
END_IF

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M50_FormatDataRow *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_/FB_1230_DataLogger *)
(* ------------------------------------------------------------ *)
METHOD PRIVATE M50_FormatDataRow : STRING(2047)
VAR
	meLaneIterID	: E_TrafficLane;
	meCameraIterID	: E_Camera; 	
END_VAR

(* --- Implementation M50_FormatDataRow --- *)
M50_FormatDataRow := '';
M50_FormatDataRow := CONCAT(M50_FormatDataRow, M60_FormatTimestamp());
M50_FormatDataRow := CONCAT(M50_FormatDataRow, '|');
M50_FormatDataRow := CONCAT(M50_FormatDataRow, M70_FormatUptime());
M50_FormatDataRow := CONCAT(M50_FormatDataRow, '|');
FOR meLaneIterID := E_TrafficLane.Nr1 TO E_TrafficLane.Nr10 DO
    M50_FormatDataRow := CONCAT(M50_FormatDataRow, SEL(inaxInductionLoopVehiclePresent[meLaneIterID], '0', '1'));
    M50_FormatDataRow := CONCAT(M50_FormatDataRow, '|');
    M50_FormatDataRow := CONCAT(M50_FormatDataRow, LREAL_TO_STRING(inalrLaneQueueTrafficWeight[meLaneIterID]));
    M50_FormatDataRow := CONCAT(M50_FormatDataRow, '|');
END_FOR
FOR meCameraIterID := E_Camera.Nr1 TO E_Camera.Nr8 DO
    M50_FormatDataRow := CONCAT(M50_FormatDataRow, LREAL_TO_STRING(inalrRefObjectWeight[meCameraIterID]));
    M50_FormatDataRow := CONCAT(M50_FormatDataRow, '|');
END_FOR
M50_FormatDataRow := CONCAT(M50_FormatDataRow, SEL(inxVideoSurveillanceSelfTestOK, '0', '1'));
M50_FormatDataRow := CONCAT(M50_FormatDataRow, '$r$n');

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M60_FormatTimestamp *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_/FB_1230_DataLogger *)
(* ------------------------------------------------------------ *)
METHOD PRIVATE M60_FormatTimestamp : STRING
VAR
    mdwSysTimeSecondsUnixFormat			: DWORD;
    mudiTimeResultCodeSysTimeRtcGet		: UDINT;
	msStepByStepDateTimeStringBuilder	: STRING;
	
    mstCurrentDate	: SysTime.SYSTIMEDATE;
	
    msYear		: STRING;
	msMonth		: STRING;
	msDay		: STRING;
	msHour		: STRING;
	msMinute	: STRING;
	msSecond	: STRING;
END_VAR

(* --- Implementation M60_FormatTimestamp --- *)
mdwSysTimeSecondsUnixFormat := SysTimeRtcGet(pResult := mudiTimeResultCodeSysTimeRtcGet);

IF mudiTimeResultCodeSysTimeRtcGet = 0 THEN

    SysTimeRtcConvertUtcToDate(
		dwTimestampUtc	:=	mdwSysTimeSecondsUnixFormat,
		pDate			:=	mstCurrentDate);

    msYear   := WORD_TO_STRING(mstCurrentDate.wYear);
    msMonth  := WORD_TO_STRING(mstCurrentDate.wMonth);
    msDay    := WORD_TO_STRING(mstCurrentDate.wDay);
    msHour   := WORD_TO_STRING(mstCurrentDate.wHour);
    msMinute := WORD_TO_STRING(mstCurrentDate.wMinute);
    msSecond := WORD_TO_STRING(mstCurrentDate.wSecond);
    																									// Add zeros for nice formatting
    IF mstCurrentDate.wMonth	< 10 THEN msMonth	:= CONCAT(STR1 := '0', STR2 := msMonth);  END_IF;
    IF mstCurrentDate.wDay  	< 10 THEN msDay		:= CONCAT(STR1 := '0', STR2 := msDay);	  END_IF;
    IF mstCurrentDate.wHour		< 10 THEN msHour	:= CONCAT(STR1 := '0', STR2 := msHour);   END_IF;
    IF mstCurrentDate.wMinute	< 10 THEN msMinute	:= CONCAT(STR1 := '0', STR2 := msMinute); END_IF;
    IF mstCurrentDate.wSecond	< 10 THEN msSecond	:= CONCAT(STR1 := '0', STR2 := msSecond); END_IF;
    																									// -- FIXED: Split CONCAT into sequential calls --
    msStepByStepDateTimeStringBuilder := CONCAT(STR1 := 'DT#', STR2 := msYear);
    msStepByStepDateTimeStringBuilder := CONCAT(STR1 := msStepByStepDateTimeStringBuilder, STR2 := '-');
    msStepByStepDateTimeStringBuilder := CONCAT(STR1 := msStepByStepDateTimeStringBuilder, STR2 := msMonth);
    msStepByStepDateTimeStringBuilder := CONCAT(STR1 := msStepByStepDateTimeStringBuilder, STR2 := '-');
    msStepByStepDateTimeStringBuilder := CONCAT(STR1 := msStepByStepDateTimeStringBuilder, STR2 := msDay);
    msStepByStepDateTimeStringBuilder := CONCAT(STR1 := msStepByStepDateTimeStringBuilder, STR2 := '-');
    msStepByStepDateTimeStringBuilder := CONCAT(STR1 := msStepByStepDateTimeStringBuilder, STR2 := msHour);
    msStepByStepDateTimeStringBuilder := CONCAT(STR1 := msStepByStepDateTimeStringBuilder, STR2 := ':');
    msStepByStepDateTimeStringBuilder := CONCAT(STR1 := msStepByStepDateTimeStringBuilder, STR2 := msMinute);
    msStepByStepDateTimeStringBuilder := CONCAT(STR1 := msStepByStepDateTimeStringBuilder, STR2 := ':');
    msStepByStepDateTimeStringBuilder := CONCAT(STR1 := msStepByStepDateTimeStringBuilder, STR2 := msSecond);
    M60_FormatTimestamp := msStepByStepDateTimeStringBuilder;
ELSE
    M60_FormatTimestamp := 'DT#1970-01-01-00:00:00';
END_IF

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M70_FormatUptime *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_/FB_1230_DataLogger *)
(* ------------------------------------------------------------ *)
METHOD PRIVATE M70_FormatUptime : STRING
VAR
    mudiCurrentTimeMs	: UDINT;
    mudiUptimeMs	: UDINT;
END_VAR


(* --- Implementation M70_FormatUptime --- *)
IF NOT _bxUptimeInitialized THEN					// --- Step 1: Initialization (executed only once) ---
    _udiStartTimeMs := SysTimeGetMs();
    _bxUptimeInitialized := TRUE;
END_IF;

mudiCurrentTimeMs := SysTimeGetMs();				// --- Step 2: Calculation of uptime ---
mudiUptimeMs := mudiCurrentTimeMs - _udiStartTimeMs;// Subtract start time from current time to get the program uptime.												
M70_FormatUptime := UDINT_TO_STRING(mudiUptimeMs);	// --- Step 3: Formatting the result ---

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M80_ResetToInitialState *)
(* Device/PLC Logic/Application/03_POUs/2_MOCK_ServiceIntegration/for_AdaptiveLogic/FB_1200_IntersectionSimulator/03_POUs_/FB_1230_DataLogger *)
(* ------------------------------------------------------------ *)
METHOD PUBLIC M80_ResetToInitialState : BOOL

(* --- Implementation M80_ResetToInitialState --- *)
											// Resets all outputs and internal variables
qxWriteOperationFailed	:= FALSE;
qdwErrorIdentifier		:= 0;
											// Resets all internal state variables
_bxHeaderChecked		:= FALSE;
_bxUptimeInitialized	:= FALSE;

IF _pbyLoggingFilePointer <> 0 THEN			// (Optional) Closes the file if it was open
     SysFileClose(hFile := _pbyLoggingFilePointer);
     _pbyLoggingFilePointer:= 0;
END_IF;

M80_ResetToInitialState := TRUE;