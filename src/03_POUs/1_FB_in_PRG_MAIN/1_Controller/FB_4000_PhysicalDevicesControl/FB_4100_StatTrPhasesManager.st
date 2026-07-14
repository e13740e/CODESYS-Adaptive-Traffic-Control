
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_4100_StatTrPhasesManager *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_4000_PhysicalDevicesControl *)
(* ============================================================ *)
(*===================================================================
	Functional Block: FB_4100_StatTrPhasesManager
	
	PURPOSE:
	Implements the main finite state machine that manages the life cycle
	and sequence of all main (static) traffic phases.
	Acts as the "shop manager" for the phase objects.
	
	WHY IT EXISTS (ARCHITECTURAL DECISION):
	Encapsulates all the logic for switching between phases, processing emergency
	modes, and synchronization. This allows the higher level (FB_CommandExecutor)
	to work with a simple "Start/Stop" model without diving into
	the implementation details of the phase cycle.
===================================================================*)
FUNCTION_BLOCK FB_4100_StatTrPhasesManager
VAR_INPUT
    ineGlobalMode						: E_GlobalMode;								// Global intersection mode.
	inxTick_2Hz250ms					: BOOL;										// Global clock signal for blinking in emergency mode.
	inxImpCmdStatTrPhaseStart			: BOOL;										// Impulse command to start a new static phase. Transit from FB_TrafficPlanner to FB_StatTrPhasesManager.
	ineCmdActiveStatTrPhase				: E_StaticTrafficPhase;						// Command specifying which static phase should be active. Transit from FB_TrafficPlanner to FB_StatTrPhasesManager.	
	inapfbStatTrPhaseLanesTrafficLights	: T_aapfbTrafficLightsOnLanesStaticPhases_POINTER_TO_FB;	// Reference to the pre-filtered and structured set of lane traffic lights belonging to static phases.
																							// By receiving an already prepared, structured data set, this block eliminates the need to know about the full list
																							// of lane traffic lights and the logic of their binding, making it more independent and reusable.
	ineNextStatTrPhaseProlongationCoef	: E_StaticTrPhaseGreenExtensionCoefficient;	// Recommendation regarding the extension coefficient for the next phase. Transit from FB_TrafficPlanner to FB_StatTrPhasesManager.
	inxTerminateCurrentStatTrPhaseGreen	: BOOL;										// Signal from FB_TrafficPlanner for further transitive transmission to FB_StaticTrPhase, which splits the signal for FB_UniversalTrTrafficLight.
END_VAR
VAR_OUTPUT
    qxStatTrPhaseGreenOn				: BOOL;										// Flag that is TRUE when the green signal is on during the current active phase.
	qxImpStatTrPhaseFinished			: BOOL;										// Signal for further transitive transmission to FB_TrafficPlanner.
	qstCurrentStatPhaseMonitoring		: ST_CurrentStaticPhaseMonitoring;
END_VAR
VAR
	_fbStatTrPhase						: T_afbStaticTrafficPhases_FB;				// Array of instances, each controlling the logic of one static phase.
	_eStatTrPhaseIter					: E_StaticTrafficPhase;
	_stPhaseTimeSettings				: T_astTimeParametersStaticTrafficPhases_ST;
END_VAR

(* --- Implementation FB_4100_StatTrPhasesManager --- *)
qxImpStatTrPhaseFinished := FALSE;

															// --- Step 1: Calculation of timings ONLY at the moment of a new phase start ---
IF inxImpCmdStatTrPhaseStart THEN
													
    _stPhaseTimeSettings[ineCmdActiveStatTrPhase] :=		// Call a method to calculate the settings for the phase that is starting NOW
		M10_CalculateGreenTime(
			mineStatTrPhase := ineCmdActiveStatTrPhase, 
			mineProlongationCoef := ineNextStatTrPhaseProlongationCoef);
END_IF
	
FOR _eStatTrPhaseIter := E_StaticTrafficPhase.F1 TO E_StaticTrafficPhase.F4 DO
		_fbStatTrPhase[_eStatTrPhaseIter](
			ineMyID								:= _eStatTrPhaseIter,
			inxImpulsCycleStart					:= (inxImpCmdStatTrPhaseStart AND (ineCmdActiveStatTrPhase = _eStatTrPhaseIter)), 
			ineGlobalMode						:= ineGlobalMode, 
			inxTick_2Hz250ms					:= inxTick_2Hz250ms, 
			instPhaseTimeSettings				:= _stPhaseTimeSettings[_eStatTrPhaseIter], 
			inapfbStatTrPhaseLanesTrafficLights	:= inapfbStatTrPhaseLanesTrafficLights[_eStatTrPhaseIter],
			inxTerminateCurrentStatTrPhaseGreen := inxTerminateCurrentStatTrPhaseGreen		// Signal from FB_TrafficPlanner for further transitive transmission to FB_StaticTrPhase, which splits the signal for FB_UniversalTrTrafficLight.
		);
END_FOR
								
CASE ineCmdActiveStatTrPhase OF					// Getting data from the required phase instance, using ineCmdActiveStatTrPhase (received from FB_TrafficPlanner) as a selector.
    E_StaticTrafficPhase.F1:
        qxStatTrPhaseGreenOn 		:= _fbStatTrPhase[E_StaticTrafficPhase.F1].qxPhaseGreenOn; 		// State for FB_RightLaneAdaptTrPhasesManager.
		qxImpStatTrPhaseFinished	:= _fbStatTrPhase[E_StaticTrafficPhase.F1].qxImpCycleFinish;	// Impulse for transitive transmission to FB_TrafficPlanner.
    E_StaticTrafficPhase.F2:
        qxStatTrPhaseGreenOn		:= _fbStatTrPhase[E_StaticTrafficPhase.F2].qxPhaseGreenOn;
		qxImpStatTrPhaseFinished	:= _fbStatTrPhase[E_StaticTrafficPhase.F2].qxImpCycleFinish;
    E_StaticTrafficPhase.F3:
        qxStatTrPhaseGreenOn		:= _fbStatTrPhase[E_StaticTrafficPhase.F3].qxPhaseGreenOn;
		qxImpStatTrPhaseFinished	:= _fbStatTrPhase[E_StaticTrafficPhase.F3].qxImpCycleFinish;
    E_StaticTrafficPhase.F4:
        qxStatTrPhaseGreenOn		:= _fbStatTrPhase[E_StaticTrafficPhase.F4].qxPhaseGreenOn;
		qxImpStatTrPhaseFinished	:= _fbStatTrPhase[E_StaticTrafficPhase.F4].qxImpCycleFinish;
END_CASE

M20_TransferCurrentStatPhaseMonitoringData();

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M10_CalculateGreenTime *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_4000_PhysicalDevicesControl/FB_4100_StatTrPhasesManager *)
(* ------------------------------------------------------------ *)
METHOD PRIVATE M10_CalculateGreenTime : ST_TrPhaseTrafficLightTimeParams
VAR_INPUT
	mineStatTrPhase			: E_StaticTrafficPhase;						// Command specifying which static phase should be active. Transit from FB_TrafficPlanner to FB_StatTrPhasesManager.
	mineProlongationCoef	: E_StaticTrPhaseGreenExtensionCoefficient;	
END_VAR

(* --- Implementation M10_CalculateGreenTime --- *)
M10_CalculateGreenTime.tRedYellow	:= GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astTimings[mineStatTrPhase].tRedYellow;
M10_CalculateGreenTime.tYellow				:= GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astTimings[mineStatTrPhase].tYellow;

CASE mineProlongationCoef OF
	
	E_StaticTrPhaseGreenExtensionCoefficient.Standard:
		M10_CalculateGreenTime.tGreen :=	GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astTimings[mineStatTrPhase].tGreen
												* GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astGreenExtensionCoeff[mineStatTrPhase][E_StaticTrPhaseGreenExtensionCoefficient.Standard].iFractionNumerator
												 / GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astGreenExtensionCoeff[mineStatTrPhase][E_StaticTrPhaseGreenExtensionCoefficient.Standard].iFractionDenominator;
		
	E_StaticTrPhaseGreenExtensionCoefficient.Extended:
		M10_CalculateGreenTime.tGreen :=	GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astTimings[mineStatTrPhase].tGreen
												 * GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astGreenExtensionCoeff[mineStatTrPhase][E_StaticTrPhaseGreenExtensionCoefficient.Extended].iFractionNumerator
												 / GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astGreenExtensionCoeff[mineStatTrPhase][E_StaticTrPhaseGreenExtensionCoefficient.Extended].iFractionDenominator;
	E_StaticTrPhaseGreenExtensionCoefficient.Maximum:
		M10_CalculateGreenTime.tGreen :=	GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astTimings[mineStatTrPhase].tGreen
												 * GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astGreenExtensionCoeff[mineStatTrPhase][E_StaticTrPhaseGreenExtensionCoefficient.Maximum].iFractionNumerator
												 / GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astGreenExtensionCoeff[mineStatTrPhase][E_StaticTrPhaseGreenExtensionCoefficient.Maximum].iFractionDenominator;
END_CASE

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M20_TransferCurrentStatPhaseMonitoringData *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_4000_PhysicalDevicesControl/FB_4100_StatTrPhasesManager *)
(* ------------------------------------------------------------ *)
METHOD M20_TransferCurrentStatPhaseMonitoringData

(* --- Implementation M20_TransferCurrentStatPhaseMonitoringData --- *)
															// 1. Active phase
qstCurrentStatPhaseMonitoring.eActivePhase := ineCmdActiveStatTrPhase;

															// 2. Coefficient (translate the input)
qstCurrentStatPhaseMonitoring.eAppliedExtensionCoeff := ineNextStatTrPhaseProlongationCoef;

															// 3. Base time (Take from the GVL configuration, NOT from the timer!)
qstCurrentStatPhaseMonitoring.tBaseGreen := GVL_SystemConfiguration.gstConfiguration.stStaticTrPhases.astTimings[ineCmdActiveStatTrPhase].tGreen;

															// 4. Calculated time (Take from the local array calculated by the M10_CalculateGreenTime method)
qstCurrentStatPhaseMonitoring.tCalculatedGreen := _stPhaseTimeSettings[ineCmdActiveStatTrPhase].tGreen;

															// 5. Elapsed time (Take from the output of the active phase block)
															// Check for 0 is needed to avoid an access error, although the array is static
IF qxStatTrPhaseGreenOn THEN
    qstCurrentStatPhaseMonitoring.tGreenTimeElapsed := _fbStatTrPhase[ineCmdActiveStatTrPhase].qtCurrentTimerET;
	
															// Calculation of the decreasing remaining time
	IF qstCurrentStatPhaseMonitoring.tCalculatedGreen > qstCurrentStatPhaseMonitoring.tGreenTimeElapsed THEN
		qstCurrentStatPhaseMonitoring.tGreenTimeRemaining := qstCurrentStatPhaseMonitoring.tCalculatedGreen - qstCurrentStatPhaseMonitoring.tGreenTimeElapsed;
	ELSE
		qstCurrentStatPhaseMonitoring.tGreenTimeRemaining := T#0s;
	END_IF;
ELSE
															
    qstCurrentStatPhaseMonitoring.tGreenTimeElapsed := T#0S;	// If not green - show zero, to not confuse with the yellow time
END_IF;

															// 6. Flags
															// Is the time extended? (Static flag - is on during the entire green time)
qstCurrentStatPhaseMonitoring.xIsPhaseExtended := (qstCurrentStatPhaseMonitoring.tCalculatedGreen > qstCurrentStatPhaseMonitoring.tBaseGreen);

															// Are we already in the prolongation zone? (Dynamic flag - will light up after the 15th second)
qstCurrentStatPhaseMonitoring.xIsExtensionHappening := (qstCurrentStatPhaseMonitoring.tGreenTimeElapsed > qstCurrentStatPhaseMonitoring.tBaseGreen);