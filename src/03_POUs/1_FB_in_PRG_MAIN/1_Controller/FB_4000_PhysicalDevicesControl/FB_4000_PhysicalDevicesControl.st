
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_4000_PhysicalDevicesControl *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_4000_PhysicalDevicesControl *)
(* ============================================================ *)
(*======================================================================
	Functional Block: FB_4000_PhysicalDevicesControl
	
	PURPOSE:
	The sole "executive director" of the system. This block acts as a bridge
	between the high-level decision-making logic and the low-level
	managers that directly control the hardware.
	
	WHY IT EXISTS (ARCHITECTURAL DECISION):
	Implements the third stage of the "Input -> Process -> Output" architecture, namely
	"Output". It encapsulates all the logic for controlling the actuators,
	distributing tasks among specialized managers (static phases, adaptive phases,
	pedestrians). This allows the main controller to remain clean and independent
	of the control implementation details.
  ======================================================================*)
FUNCTION_BLOCK FB_4000_PhysicalDevicesControl
VAR_INPUT
															// --- Global control signals (Inputs from FB_Controller) ---
	inxSystemOn							: BOOL;								// Command flag to start/stop the entire work cycle.
    ineGlobalMode						: E_GlobalMode;						// Interrupt flag for transferring all subsystems to emergency mode.
	inaxTicksPackage					: T_axTickPacket_BOOL;				// Array to store results. Ideal for compact transmission.
    inaxPedBtns							: T_aaxPedestrianButtonsAtCrossings_BOOL;	// Array of arrays containing the "raw" states of all 24 physical buttons.
	
															// --- Commands from the planner (FB_TrafficPlanner) ---
	inePlannedNextStatTrPhase			: E_StaticTrafficPhase;				// Signal for the Adaptive phases manager.
	ineCmdActiveStatTrPhase				: E_StaticTrafficPhase;				// Command specifying which static phase should be active. Transit from FB_TrafficPlanner to FB_StatTrPhasesManager.
    inxImpCmdStatTrPhaseStart			: BOOL;								// Impulse command to start a new static phase. Transit from FB_TrafficPlanner to FB_StatTrPhasesManager.
    inaxPedPhasesFinalCalls				: T_axPedestrianCrossings_BOOL;		// Final, aggregated calls for pedestrian phases.
	inxTerminateCurrentStatTrPhaseGreen	: BOOL;								// Signal from FB_TrafficPlanner for further transitive transmission to FB_StaticTrPhase, which splits the signal for FB_UniversalTrTrafficLight.
	ineNextStatTrPhaseProlongationCoef	: E_StaticTrPhaseGreenExtensionCoefficient;	// Recommendation regarding the extension coefficient for the next phase. Transit from FB_TrafficPlanner to FB_StatTrPhasesManager.
END_VAR
VAR_OUTPUT
	qaePedBtnsLEDStates					: T_aaeLEDPedButtonsAtCrossings_ENUM;		// Array of arrays determining the logical state of each LED indicator.
	qaxImpPedBtnPressSound				: T_axPedestrianCrossings_BOOL;				// Array of impulse commands to play the button press confirmation sound.
	qaxPedBtnGroupsGeneralRequests		: T_axPedestrianCrossings_BOOL;				// Array storing aggregated requests received from button groups. Signal for further transitive transmission to FB_TrafficPlanner.
	qaxImpResetLatchedPedRequests		: T_axPedestrianCrossings_BOOL;				// Impulse commands to reset requests from the buttons.
	qxImpStatTrPhaseFinished			: BOOL;										// Signal for further transitive transmission to FB_TrafficPlanner.
	qxActiveStatTrPhaseGreenOn			: BOOL;										// Signal for further transitive transmission to FB_TrafficPlanner and FB_RightLaneAdaptTrPhasesManager.
	qstCurrentStatPhaseMonitoring		: ST_CurrentStaticPhaseMonitoring;			// Data packet for visualization.
END_VAR
VAR_IN_OUT
    ioafbAllTrTrafficLights				: T_afbTrafficLightsOnLanes_FB;				// Reference to the complete register of all traffic light objects for vehicles.
    ioafbAllPedTrafficLights			: T_afbPedestrianLightsAtCrossings_FB;		// Reference to the complete register of all traffic light objects for pedestrians.
END_VAR
VAR
															// --- Internal managers controlling the hardware ---
    _fbStatTrPhasesManager				: FB_4100_StatTrPhasesManager;
    _fbPedGreenPhasesManager			: FB_4300_PedGreenPhasesManager;
    _fbRightLaneAdaptTrPhasesManager	: FB_4200_RightLaneAdaptTrPhasesManager;
	
    _afbPedBtnGroup						: T_afbPedestrianButtonGroups_FB;

															// --- Intermediate variables for data exchange between managers ---
    _eActiveStatTrPhase					: E_StaticTrafficPhase;
    _xImpulsStatTrPhaseStart			: BOOL;
	_axImpulsResetLatchedPedRequests	: T_axPedestrianCrossings_BOOL;

	
	_apfbStatTrPhasesTrafficLights 		: T_aapfbTrafficLightsOnLanesStaticPhases_POINTER_TO_FB;
	_apfbAdaptTrPhasesTrafficLights		: T_apfbTrafficLightsAdaptivePhases_POINTER_TO_FB;
	_apfbAllPedTrafficLights			: T_apfbPedestrianLights_POINTER_TO_FB;
	
	_eStatPhasesIter					: E_StaticTrafficPhase;
	_eStatPhaseLanesIter				: E_StaticTrPhaseLane;
	_eAdaptPhasesIter					: E_AdaptiveTrafficPhase;
	_ePedCrossingsIter					: E_PedestrianCrossing;
	
	_xInitialized						: BOOL := FALSE;
END_VAR

(* --- Implementation FB_4000_PhysicalDevicesControl --- *)
IF NOT _xInitialized THEN 
															// Populate the array of pointers - "assemble" the working set of 8 pointers to traffic lights for static phases.
															// This approach separates the configuration (in GVL) from the logic. The static phase manager
															// receives a ready, structured set of resources without knowing how it was formed.
	FOR _eStatPhasesIter := E_StaticTrafficPhase.F1 TO E_StaticTrafficPhase.F4 DO	
		FOR _eStatPhaseLanesIter := E_StaticTrPhaseLane.First TO E_StaticTrPhaseLane.Second DO
			_apfbStatTrPhasesTrafficLights[_eStatPhasesIter][_eStatPhaseLanesIter] :=
				 ADR (ioafbAllTrTrafficLights[GVL_StaticTrPhasesStructure.gastStaticTrPhases[_eStatPhasesIter].aeLanes[_eStatPhaseLanesIter]]);
		END_FOR;
	END_FOR;

															// Populate the array of references - "assemble" the working set of 2 references to traffic lights for adaptive phases.
	FOR _eAdaptPhasesIter := E_AdaptiveTrafficPhase.F2_3 TO E_AdaptiveTrafficPhase.F4_1 DO
		_apfbAdaptTrPhasesTrafficLights[_eAdaptPhasesIter] :=
			 ADR(ioafbAllTrTrafficLights[GVL_StaticTrPhasesStructure.gaeAdaptiveTrPhases[_eAdaptPhasesIter]]);
	END_FOR;
	
	FOR _ePedCrossingsIter := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO
		_apfbAllPedTrafficLights[_ePedCrossingsIter] := ADR(ioafbAllPedTrafficLights[_ePedCrossingsIter]);
	END_FOR;

    _xInitialized := TRUE;
END_IF;

															// Sequential call of methods implementing the "Input -> Process -> Output" architectural pattern at the executor level.
															// Such order guarantees that managers with a higher priority (static phases) are executed first,
															// and their results (e.g. _eActiveStatTrPhase) are used as input data for managers with lower priority.
   
M20_ControlAdaptTrPhasesManager ();							// Step 2: Control the adaptive right lanes
M10_ControlStatTrPhasesManager ();							// Step 1: Control the main traffic phases
M30_ControlPedGreenPhasesManager();							// Step 3: Control the pedestrian traffic lights
M40_ProcessPedBtnGroups();									// Step 4: Control the indication on the buttons

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M10_ControlStatTrPhasesManager *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_4000_PhysicalDevicesControl/FB_4000_PhysicalDevicesControl *)
(* ------------------------------------------------------------ *)
// Encapsulates the logic of data preparation and calling the static phases manager.
METHOD PRIVATE M10_ControlStatTrPhasesManager

(* --- Implementation M10_ControlStatTrPhasesManager --- *)
_fbStatTrPhasesManager(														// Call the main phases manager.
	ineGlobalMode						:= ineGlobalMode,
	inxTick_2Hz250ms					:= inaxTicksPackage[E_Tick._2Hz250ms],
	inapfbStatTrPhaseLanesTrafficLights	:= _apfbStatTrPhasesTrafficLights,
	inxImpCmdStatTrPhaseStart			:= inxImpCmdStatTrPhaseStart,			// Impulse command to start a new static phase. Transit from FB_TrafficPlanner to FB_StatTrPhasesManager.
	ineCmdActiveStatTrPhase				:= ineCmdActiveStatTrPhase,	    		// Command specifying which static phase should be active. Transit from FB_TrafficPlanner to FB_StatTrPhasesManager.
	ineNextStatTrPhaseProlongationCoef 	:= ineNextStatTrPhaseProlongationCoef,	// Recommendation regarding the extension coefficient for the next phase. Transit from FB_TrafficPlanner to FB_StatTrPhasesManager.
	inxTerminateCurrentStatTrPhaseGreen	:= inxTerminateCurrentStatTrPhaseGreen,	// Signal from FB_TrafficPlanner for further transitive transmission to FB_StaticTrPhase, which splits the signal for FB_UniversalTrTrafficLight.
		
	qxImpStatTrPhaseFinished			=> qxImpStatTrPhaseFinished,			// Signal for further transitive transmission to FB_TrafficPlanner.
	qxStatTrPhaseGreenOn				=> qxActiveStatTrPhaseGreenOn,			// State for FB_RightLaneAdaptTrPhasesManager.
	qstCurrentStatPhaseMonitoring		=> qstCurrentStatPhaseMonitoring
);

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M20_ControlAdaptTrPhasesManager *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_4000_PhysicalDevicesControl/FB_4000_PhysicalDevicesControl *)
(* ------------------------------------------------------------ *)
// Encapsulates the logic of data preparation and calling the adaptive phases manager.
METHOD PRIVATE M20_ControlAdaptTrPhasesManager

(* --- Implementation M20_ControlAdaptTrPhasesManager --- *)
_fbRightLaneAdaptTrPhasesManager(												// Call the adaptive phases manager.
	inePlannedNextStatTrPhase			:= inePlannedNextStatTrPhase,
    ineCurrentStatTrPhase				:= ineCmdActiveStatTrPhase,
    inxImpCmdStatTrPhaseStart			:= inxImpCmdStatTrPhaseStart,
    inxActiveStatTrPhaseGreenOn			:= qxActiveStatTrPhaseGreenOn,    
	inaxPedPhasesFinalCalls				:= inaxPedPhasesFinalCalls, 				// Temporarily taking from the local variable
    ineGlobalMode             			:= ineGlobalMode,
    inxTick_2Hz250ms					:= inaxTicksPackage[E_Tick._2Hz250ms],
	inapfbAdaptTrPhasesTrafficLights	:= _apfbAdaptTrPhasesTrafficLights 			// !!! Passing the array of pointers to the specific necessary traffic lights from the universal array
);

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M30_ControlPedGreenPhasesManager *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_4000_PhysicalDevicesControl/FB_4000_PhysicalDevicesControl *)
(* ------------------------------------------------------------ *)
// Encapsulates the call to the pedestrian traffic lights manager.
METHOD PRIVATE M30_ControlPedGreenPhasesManager

(* --- Implementation M30_ControlPedGreenPhasesManager --- *)
																		// Call the pedestrian manager, passing it the necessary synchronization signals
																		// and references to the full set of pedestrian traffic lights.
_fbPedGreenPhasesManager(
	ineActiveStatTrPhase				:= ineCmdActiveStatTrPhase,
	inxImpulsStatTrPhaseStart			:= inxImpCmdStatTrPhaseStart,
	inaxPedPhasesFinalCalls				:= inaxPedPhasesFinalCalls,
	ineGlobalMode						:= ineGlobalMode,
	inaxTicksPackage					:= inaxTicksPackage,
	inapfbAllPedTrafficLights			:= _apfbAllPedTrafficLights,
	qaxResetLatchedPedRequests			=> qaxImpResetLatchedPedRequests
);

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M40_ProcessPedBtnGroups *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/1_Controller/FB_4000_PhysicalDevicesControl/FB_4000_PhysicalDevicesControl *)
(* ------------------------------------------------------------ *)
// Encapsulates the processing logic of all pedestrian button groups.
METHOD PRIVATE M40_ProcessPedBtnGroups
VAR
	mePedCrossingIter : E_PedestrianCrossing;
END_VAR

(* --- Implementation M40_ProcessPedBtnGroups --- *)
															// In a universal loop, call each instance of the button control block,
															// passing it a "slice" of data relevant only to its crossing.
															
FOR mePedCrossingIter := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO
		_afbPedBtnGroup[mePedCrossingIter](
			ineGlobalMode					:= ineGlobalMode,											// Pass the "truth" about the global mode.
			inaxPedBtnPressed 				:= inaxPedBtns[mePedCrossingIter],							// Pass the "slice" - a 1D array of button states relating only to the current crossing.
			inxResetBtnGroupRequests		:= qaxImpResetLatchedPedRequests[mePedCrossingIter],		// Pass the impulse to reset the latched request for the current crossing.
			inxTick_1Hz500ms				:= inaxTicksPackage[E_Tick._1Hz500ms],						// Pass the universal clock signal to implement blinking.
			ioaePedBtnsLEDState				:= qaePedBtnsLEDStates[mePedCrossingIter],					// Pass a reference to the corresponding "row-slice" (1D array) in the shared array of LED states, relating only to the current crossing.
			qxImpPedBtnPressSound  			=> qaxImpPedBtnPressSound[mePedCrossingIter],				// Get the impulse command to play the sound and store it in the corresponding cell of the output array.
			qxPedRequestActivated			=> qaxPedBtnGroupsGeneralRequests[mePedCrossingIter]		// Get the aggregated flag request from the current button group and store it in the corresponding cell of the intermediate array.
		);
END_FOR