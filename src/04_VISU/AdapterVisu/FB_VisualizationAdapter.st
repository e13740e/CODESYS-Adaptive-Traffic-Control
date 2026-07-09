
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_VisualizationAdapter *)
(* Device/PLC Logic/Application/04_VISU/AdapterVisu *)
(* ============================================================ *)
(* ====================================================================
	POU/FB: FB_VisualizationAdapter
	
	PURPOSE:
	Adapter block for mapping visualization variables (HMI) to PLC logic variables.
==================================================================== *)
FUNCTION_BLOCK FB_VisualizationAdapter
VAR
	ButtonShowArrows		: BOOL := FALSE;
	ButtonPanelPedestrian	: BOOL := FALSE;
	ButtonTrafficDetection	: BOOL := FALSE;
	ButtonATCS				: BOOL := FALSE;
END_VAR

(* --- Implementation FB_VisualizationAdapter --- *)
/// 000

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M1_IN *)
(* Device/PLC Logic/Application/04_VISU/AdapterVisu/FB_VisualizationAdapter *)
(* ------------------------------------------------------------ *)
METHOD PUBLIC M1_IN
VAR_IN_OUT
	mioaaxPedBtns	: T_aaxPedestrianButtonsAtCrossings_BOOL;
END_VAR

(* --- Implementation M1_IN --- *)
	// --- Buttons at pedestrian crossing 1p ---
	mioaaxPedBtns[E_PedestrianCrossing.Nr1][ E_PedestrianButton.PK_1] := GVL_AdaptVizu.gvisu_xPedButton_1_1;
	mioaaxPedBtns[E_PedestrianCrossing.Nr1][ E_PedestrianButton.PK_2] := GVL_AdaptVizu.gvisu_xPedButton_1_2;
	mioaaxPedBtns[E_PedestrianCrossing.Nr1][ E_PedestrianButton.PK_3] := GVL_AdaptVizu.gvisu_xPedButton_1_3;
	mioaaxPedBtns[E_PedestrianCrossing.Nr1][ E_PedestrianButton.PK_4] := GVL_AdaptVizu.gvisu_xPedButton_1_4;
	mioaaxPedBtns[E_PedestrianCrossing.Nr1][ E_PedestrianButton.PK_5] := GVL_AdaptVizu.gvisu_xPedButton_1_5;
	mioaaxPedBtns[E_PedestrianCrossing.Nr1][ E_PedestrianButton.PK_6] := GVL_AdaptVizu.gvisu_xPedButton_1_6;
	
	// --- Buttons at pedestrian crossing 2p ---	
	mioaaxPedBtns[E_PedestrianCrossing.Nr2][ E_PedestrianButton.PK_1] := GVL_AdaptVizu.gvisu_xPedButton_2_1;
	mioaaxPedBtns[E_PedestrianCrossing.Nr2][ E_PedestrianButton.PK_2] := GVL_AdaptVizu.gvisu_xPedButton_2_2;
	mioaaxPedBtns[E_PedestrianCrossing.Nr2][ E_PedestrianButton.PK_3] := GVL_AdaptVizu.gvisu_xPedButton_2_3;
	mioaaxPedBtns[E_PedestrianCrossing.Nr2][ E_PedestrianButton.PK_4] := GVL_AdaptVizu.gvisu_xPedButton_2_4;
	mioaaxPedBtns[E_PedestrianCrossing.Nr2][ E_PedestrianButton.PK_5] := GVL_AdaptVizu.gvisu_xPedButton_2_5;
	mioaaxPedBtns[E_PedestrianCrossing.Nr2][ E_PedestrianButton.PK_6] := GVL_AdaptVizu.gvisu_xPedButton_2_6;
	
	// --- Buttons at pedestrian crossing 3p ---
	mioaaxPedBtns[E_PedestrianCrossing.Nr3][ E_PedestrianButton.PK_1] := GVL_AdaptVizu.gvisu_xPedButton_3_1;
	mioaaxPedBtns[E_PedestrianCrossing.Nr3][ E_PedestrianButton.PK_2] := GVL_AdaptVizu.gvisu_xPedButton_3_2;
	mioaaxPedBtns[E_PedestrianCrossing.Nr3][ E_PedestrianButton.PK_3] := GVL_AdaptVizu.gvisu_xPedButton_3_3;
	mioaaxPedBtns[E_PedestrianCrossing.Nr3][ E_PedestrianButton.PK_4] := GVL_AdaptVizu.gvisu_xPedButton_3_4;
	mioaaxPedBtns[E_PedestrianCrossing.Nr3][ E_PedestrianButton.PK_5] := GVL_AdaptVizu.gvisu_xPedButton_3_5;
	mioaaxPedBtns[E_PedestrianCrossing.Nr3][ E_PedestrianButton.PK_6] := GVL_AdaptVizu.gvisu_xPedButton_3_6;
	
	// --- Buttons at pedestrian crossing 4p ---
    mioaaxPedBtns[E_PedestrianCrossing.Nr4][ E_PedestrianButton.PK_1] := GVL_AdaptVizu.gvisu_xPedButton_4_1;
	mioaaxPedBtns[E_PedestrianCrossing.Nr4][ E_PedestrianButton.PK_2] := GVL_AdaptVizu.gvisu_xPedButton_4_2;
	mioaaxPedBtns[E_PedestrianCrossing.Nr4][ E_PedestrianButton.PK_3] := GVL_AdaptVizu.gvisu_xPedButton_4_3;
	mioaaxPedBtns[E_PedestrianCrossing.Nr4][ E_PedestrianButton.PK_4] := GVL_AdaptVizu.gvisu_xPedButton_4_4;
	mioaaxPedBtns[E_PedestrianCrossing.Nr4][ E_PedestrianButton.PK_5] := GVL_AdaptVizu.gvisu_xPedButton_4_5;
	mioaaxPedBtns[E_PedestrianCrossing.Nr4][ E_PedestrianButton.PK_6] := GVL_AdaptVizu.gvisu_xPedButton_4_6;

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M2_OUT *)
(* Device/PLC Logic/Application/04_VISU/AdapterVisu/FB_VisualizationAdapter *)
(* ------------------------------------------------------------ *)
METHOD PUBLIC M2_OUT
VAR_IN_OUT
	mioaxRedTrLamp			: T_aaxPhysTrafficLightsOnLanes_BOOL;			// --- Red lamps of traffic lights ---
	mioaxYellowTrLamp		: T_aaxPhysTrafficLightsOnLanes_BOOL;			// --- Yellow lamps of traffic lights ---
	mioaxGreenTrLamp		: T_aaxPhysTrafficLightsOnLanes_BOOL;			// --- Green lamps of traffic lights ---
	
	mioaxRedPedLamp			: T_aaxPhysPedestrianLightsAtCrossings_BOOL;	// --- Red lamps of pedestrian lights ---
	mioaxRedBikeLamp		: T_aaxPhysBicycleLightsAtCrossings_BOOL;		// --- Red lamps of bicycle lights ---
	
	mioaxGreenPedLamp		: T_aaxPhysPedestrianLightsAtCrossings_BOOL;	// --- Green lamps of pedestrian lights ---
	mioaxGreenBikeLamp		: T_aaxPhysBicycleLightsAtCrossings_BOOL;		// --- Green lamps of bicycle lights ---
	
	mioaxPedBtnsLED			: T_aaxLEDPedButtonsAtCrossings_BOOL;			// Matrix of pedestrian button LEDs
	mioaxPedCrossingSpeaker	: T_axPedestrianCrossings_BOOL;					// Pedestrian crossing speakers
	mioaxScheduleRequest	: T_axPedestrianCrossings_BOOL;							
	
	miotodSysTime			: TOD;
END_VAR

(* --- Implementation M2_OUT --- *)
// --- OUTPUTS ---	
	// --- Yellow lamps of traffic lights ---
	GVL_AdaptVizu.gvisu_xRedTrLamp_1_1	:= mioaxRedTrLamp[E_TrafficLane.Nr1][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xRedTrLamp_1_2	:= mioaxRedTrLamp[E_TrafficLane.Nr1][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xRedTrLamp_2_1	:= mioaxRedTrLamp[E_TrafficLane.Nr2][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xRedTrLamp_2_2	:= mioaxRedTrLamp[E_TrafficLane.Nr2][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xRedTrLamp_3_1	:= mioaxRedTrLamp[E_TrafficLane.Nr3][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xRedTrLamp_3_2	:= mioaxRedTrLamp[E_TrafficLane.Nr3][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xRedTrLamp_4_1	:= mioaxRedTrLamp[E_TrafficLane.Nr4][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xRedTrLamp_4_2	:= mioaxRedTrLamp[E_TrafficLane.Nr4][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xRedTrLamp_5_1	:= mioaxRedTrLamp[E_TrafficLane.Nr5][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xRedTrLamp_5_2	:= mioaxRedTrLamp[E_TrafficLane.Nr5][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xRedTrLamp_6_1	:= mioaxRedTrLamp[E_TrafficLane.Nr6][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xRedTrLamp_6_2	:= mioaxRedTrLamp[E_TrafficLane.Nr6][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xRedTrLamp_7_1	:= mioaxRedTrLamp[E_TrafficLane.Nr7][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xRedTrLamp_7_2	:= mioaxRedTrLamp[E_TrafficLane.Nr7][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xRedTrLamp_8_1	:= mioaxRedTrLamp[E_TrafficLane.Nr8][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xRedTrLamp_8_2	:= mioaxRedTrLamp[E_TrafficLane.Nr8][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xRedTrLamp_9_1	:= mioaxRedTrLamp[E_TrafficLane.Nr9][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xRedTrLamp_9_2	:= mioaxRedTrLamp[E_TrafficLane.Nr9][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xRedTrLamp_10_1	:= mioaxRedTrLamp[E_TrafficLane.Nr10][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xRedTrLamp_10_2	:= mioaxRedTrLamp[E_TrafficLane.Nr10][E_PhysTrafficLightsInLane.Nr2];

	// --- Yellow lamps of traffic lights ---
	GVL_AdaptVizu.gvisu_xYellowTrLamp_1_1	:= mioaxYellowTrLamp[E_TrafficLane.Nr1][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_1_2	:= mioaxYellowTrLamp[E_TrafficLane.Nr1][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_2_1	:= mioaxYellowTrLamp[E_TrafficLane.Nr2][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_2_2	:= mioaxYellowTrLamp[E_TrafficLane.Nr2][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_3_1	:= mioaxYellowTrLamp[E_TrafficLane.Nr3][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_3_2	:= mioaxYellowTrLamp[E_TrafficLane.Nr3][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_4_1	:= mioaxYellowTrLamp[E_TrafficLane.Nr4][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_4_2	:= mioaxYellowTrLamp[E_TrafficLane.Nr4][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_5_1	:= mioaxYellowTrLamp[E_TrafficLane.Nr5][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_5_2	:= mioaxYellowTrLamp[E_TrafficLane.Nr5][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_6_1	:= mioaxYellowTrLamp[E_TrafficLane.Nr6][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_6_2	:= mioaxYellowTrLamp[E_TrafficLane.Nr6][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_7_1	:= mioaxYellowTrLamp[E_TrafficLane.Nr7][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_7_2	:= mioaxYellowTrLamp[E_TrafficLane.Nr7][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_8_1	:= mioaxYellowTrLamp[E_TrafficLane.Nr8][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_8_2	:= mioaxYellowTrLamp[E_TrafficLane.Nr8][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_9_1	:= mioaxYellowTrLamp[E_TrafficLane.Nr9][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_9_2	:= mioaxYellowTrLamp[E_TrafficLane.Nr9][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_10_1	:= mioaxYellowTrLamp[E_TrafficLane.Nr10][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xYellowTrLamp_10_2	:= mioaxYellowTrLamp[E_TrafficLane.Nr10][E_PhysTrafficLightsInLane.Nr2];

	// --- Green lamps of traffic lights ---
	GVL_AdaptVizu.gvisu_xGreenTrLamp_1_1	:= mioaxGreenTrLamp[E_TrafficLane.Nr1][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_1_2	:= mioaxGreenTrLamp[E_TrafficLane.Nr1][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_2_1	:= mioaxGreenTrLamp[E_TrafficLane.Nr2][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_2_2	:= mioaxGreenTrLamp[E_TrafficLane.Nr2][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_3_1	:= mioaxGreenTrLamp[E_TrafficLane.Nr3][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_3_2	:= mioaxGreenTrLamp[E_TrafficLane.Nr3][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_4_1	:= mioaxGreenTrLamp[E_TrafficLane.Nr4][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_4_2	:= mioaxGreenTrLamp[E_TrafficLane.Nr4][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_5_1	:= mioaxGreenTrLamp[E_TrafficLane.Nr5][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_5_2	:= mioaxGreenTrLamp[E_TrafficLane.Nr5][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_6_1	:= mioaxGreenTrLamp[E_TrafficLane.Nr6][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_6_2	:= mioaxGreenTrLamp[E_TrafficLane.Nr6][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_7_1	:= mioaxGreenTrLamp[E_TrafficLane.Nr7][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_7_2	:= mioaxGreenTrLamp[E_TrafficLane.Nr7][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_8_1	:= mioaxGreenTrLamp[E_TrafficLane.Nr8][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_8_2	:= mioaxGreenTrLamp[E_TrafficLane.Nr8][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_9_1	:= mioaxGreenTrLamp[E_TrafficLane.Nr9][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_9_2	:= mioaxGreenTrLamp[E_TrafficLane.Nr9][E_PhysTrafficLightsInLane.Nr2];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_10_1	:= mioaxGreenTrLamp[E_TrafficLane.Nr10][E_PhysTrafficLightsInLane.Nr1];
	GVL_AdaptVizu.gvisu_xGreenTrLamp_10_2	:= mioaxGreenTrLamp[E_TrafficLane.Nr10][E_PhysTrafficLightsInLane.Nr2];

	// --- Physical outputs (pedestrian, declared separately) ---
	// --- Red lamps of pedestrian lights ---
	GVL_AdaptVizu.gvisu_xRedPedLamp_1p_1	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr1][E_PhysPedestrianLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xRedPedLamp_1p_2	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr1][E_PhysPedestrianLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xRedPedLamp_1p_3	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr1][E_PhysPedestrianLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xRedPedLamp_1p_4	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr1][E_PhysPedestrianLightsAtCrossing.Nr4];
	
	GVL_AdaptVizu.gvisu_xRedBikeLamp_1p_1	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr1][E_PhysBicycleLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xRedBikeLamp_1p_2	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr1][E_PhysBicycleLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xRedBikeLamp_1p_3	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr1][E_PhysBicycleLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xRedBikeLamp_1p_4	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr1][E_PhysBicycleLightsAtCrossing.Nr4];
	
	GVL_AdaptVizu.gvisu_xRedPedLamp_2p_1	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr2][E_PhysPedestrianLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xRedPedLamp_2p_2	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr2][E_PhysPedestrianLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xRedPedLamp_2p_3	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr2][E_PhysPedestrianLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xRedPedLamp_2p_4	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr2][E_PhysPedestrianLightsAtCrossing.Nr4];
	
	GVL_AdaptVizu.gvisu_xRedBikeLamp_2p_1	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr2][E_PhysBicycleLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xRedBikeLamp_2p_2	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr2][E_PhysBicycleLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xRedBikeLamp_2p_3	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr2][E_PhysBicycleLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xRedBikeLamp_2p_4	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr2][E_PhysBicycleLightsAtCrossing.Nr4];
	
	GVL_AdaptVizu.gvisu_xRedPedLamp_3p_1	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr3][E_PhysPedestrianLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xRedPedLamp_3p_2	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr3][E_PhysPedestrianLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xRedPedLamp_3p_3	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr3][E_PhysPedestrianLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xRedPedLamp_3p_4	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr3][E_PhysPedestrianLightsAtCrossing.Nr4];
	
	GVL_AdaptVizu.gvisu_xRedBikeLamp_3p_1	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr3][E_PhysBicycleLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xRedBikeLamp_3p_2	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr3][E_PhysBicycleLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xRedBikeLamp_3p_3	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr3][E_PhysBicycleLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xRedBikeLamp_3p_4	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr3][E_PhysBicycleLightsAtCrossing.Nr4];
	
	GVL_AdaptVizu.gvisu_xRedPedLamp_4p_1	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr4][E_PhysPedestrianLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xRedPedLamp_4p_2	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr4][E_PhysPedestrianLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xRedPedLamp_4p_3	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr4][E_PhysPedestrianLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xRedPedLamp_4p_4	:= mioaxRedPedLamp[E_PedestrianCrossing.Nr4][E_PhysPedestrianLightsAtCrossing.Nr4];
	
	GVL_AdaptVizu.gvisu_xRedBikeLamp_4p_1	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr4][E_PhysBicycleLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xRedBikeLamp_4p_2	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr4][E_PhysBicycleLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xRedBikeLamp_4p_3	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr4][E_PhysBicycleLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xRedBikeLamp_4p_4	:= mioaxRedBikeLamp[E_PedestrianCrossing.Nr4][E_PhysBicycleLightsAtCrossing.Nr4];
	
	// --- Green lamps of pedestrian lights ---
	GVL_AdaptVizu.gvisu_xGreenPedLamp_1p_1	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr1][E_PhysPedestrianLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xGreenPedLamp_1p_2	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr1][E_PhysPedestrianLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xGreenPedLamp_1p_3	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr1][E_PhysPedestrianLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xGreenPedLamp_1p_4	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr1][E_PhysPedestrianLightsAtCrossing.Nr4];
	
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_1p_1	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr1][E_PhysBicycleLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_1p_2	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr1][E_PhysBicycleLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_1p_3	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr1][E_PhysBicycleLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_1p_4	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr1][E_PhysBicycleLightsAtCrossing.Nr4];
	
	GVL_AdaptVizu.gvisu_xGreenPedLamp_2p_1	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr2][E_PhysPedestrianLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xGreenPedLamp_2p_2	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr2][E_PhysPedestrianLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xGreenPedLamp_2p_3	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr2][E_PhysPedestrianLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xGreenPedLamp_2p_4	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr2][E_PhysPedestrianLightsAtCrossing.Nr4];
	
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_2p_1	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr2][E_PhysBicycleLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_2p_2	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr2][E_PhysBicycleLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_2p_3	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr2][E_PhysBicycleLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_2p_4	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr2][E_PhysBicycleLightsAtCrossing.Nr4];
	
	GVL_AdaptVizu.gvisu_xGreenPedLamp_3p_1	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr3][E_PhysPedestrianLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xGreenPedLamp_3p_2	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr3][E_PhysPedestrianLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xGreenPedLamp_3p_3	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr3][E_PhysPedestrianLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xGreenPedLamp_3p_4	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr3][E_PhysPedestrianLightsAtCrossing.Nr4];
	
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_3p_1	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr3][E_PhysBicycleLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_3p_2	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr3][E_PhysBicycleLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_3p_3	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr3][E_PhysBicycleLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_3p_4	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr3][E_PhysBicycleLightsAtCrossing.Nr4];
	
	GVL_AdaptVizu.gvisu_xGreenPedLamp_4p_1	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr4][E_PhysPedestrianLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xGreenPedLamp_4p_2	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr4][E_PhysPedestrianLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xGreenPedLamp_4p_3	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr4][E_PhysPedestrianLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xGreenPedLamp_4p_4	:= mioaxGreenPedLamp[E_PedestrianCrossing.Nr4][E_PhysPedestrianLightsAtCrossing.Nr4];
	
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_4p_1	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr4][E_PhysBicycleLightsAtCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_4p_2	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr4][E_PhysBicycleLightsAtCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_4p_3	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr4][E_PhysBicycleLightsAtCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xGreenBikeLamp_4p_4	:= mioaxGreenBikeLamp[E_PedestrianCrossing.Nr4][E_PhysBicycleLightsAtCrossing.Nr4];
		
	// --- Pedestrian button LEDs ---
	GVL_AdaptVizu.gvisu_xPedLED_1_1	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr1][E_PedestrianButton.PK_1]; 
	GVL_AdaptVizu.gvisu_xPedLED_1_2	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr1][E_PedestrianButton.PK_2];
	GVL_AdaptVizu.gvisu_xPedLED_1_3	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr1][E_PedestrianButton.PK_3];
	GVL_AdaptVizu.gvisu_xPedLED_1_4	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr1][E_PedestrianButton.PK_4];
	GVL_AdaptVizu.gvisu_xPedLED_1_5	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr1][E_PedestrianButton.PK_5];
	GVL_AdaptVizu.gvisu_xPedLED_1_6	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr1][E_PedestrianButton.PK_6];
	
	GVL_AdaptVizu.gvisu_xPedLED_2_1	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr2][E_PedestrianButton.PK_1];
	GVL_AdaptVizu.gvisu_xPedLED_2_2	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr2][E_PedestrianButton.PK_2];
	GVL_AdaptVizu.gvisu_xPedLED_2_3	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr2][E_PedestrianButton.PK_3];
	GVL_AdaptVizu.gvisu_xPedLED_2_4	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr2][E_PedestrianButton.PK_4];
	GVL_AdaptVizu.gvisu_xPedLED_2_5	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr2][E_PedestrianButton.PK_5];
	GVL_AdaptVizu.gvisu_xPedLED_2_6	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr2][E_PedestrianButton.PK_6];
	
	GVL_AdaptVizu.gvisu_xPedLED_3_1	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr3][E_PedestrianButton.PK_1];
	GVL_AdaptVizu.gvisu_xPedLED_3_2	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr3][E_PedestrianButton.PK_2];
	GVL_AdaptVizu.gvisu_xPedLED_3_3	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr3][E_PedestrianButton.PK_3];
	GVL_AdaptVizu.gvisu_xPedLED_3_4	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr3][E_PedestrianButton.PK_4];
	GVL_AdaptVizu.gvisu_xPedLED_3_5	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr3][E_PedestrianButton.PK_5];
	GVL_AdaptVizu.gvisu_xPedLED_3_6	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr3][E_PedestrianButton.PK_6];
	
	GVL_AdaptVizu.gvisu_xPedLED_4_1	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr4][E_PedestrianButton.PK_1];
	GVL_AdaptVizu.gvisu_xPedLED_4_2	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr4][E_PedestrianButton.PK_2];
	GVL_AdaptVizu.gvisu_xPedLED_4_3	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr4][E_PedestrianButton.PK_3];
	GVL_AdaptVizu.gvisu_xPedLED_4_4	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr4][E_PedestrianButton.PK_4];
	GVL_AdaptVizu.gvisu_xPedLED_4_5	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr4][E_PedestrianButton.PK_5];
	GVL_AdaptVizu.gvisu_xPedLED_4_6	:= mioaxPedBtnsLED[E_PedestrianCrossing.Nr4][E_PedestrianButton.PK_6];
	
	// --- Pedestrian crossing speakers ---
	GVL_AdaptVizu.gvisu_xPedCrossingSpeaker_1p	:= mioaxPedCrossingSpeaker[E_PedestrianCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xPedCrossingSpeaker_2p	:= mioaxPedCrossingSpeaker[E_PedestrianCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xPedCrossingSpeaker_3p	:= mioaxPedCrossingSpeaker[E_PedestrianCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xPedCrossingSpeaker_4p	:= mioaxPedCrossingSpeaker[E_PedestrianCrossing.Nr4];
		
	GVL_AdaptVizu.gvisu_todSysTime				:= miotodSysTime;
	GVL_AdaptVizu.gvisu_xScheduleRequest_1p	:= mioaxScheduleRequest[E_PedestrianCrossing.Nr1];
	GVL_AdaptVizu.gvisu_xScheduleRequest_2p	:= mioaxScheduleRequest[E_PedestrianCrossing.Nr2];
	GVL_AdaptVizu.gvisu_xScheduleRequest_3p	:= mioaxScheduleRequest[E_PedestrianCrossing.Nr3];
	GVL_AdaptVizu.gvisu_xScheduleRequest_4p	:= mioaxScheduleRequest[E_PedestrianCrossing.Nr4];

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M3_UpdateSimulatorGreen *)
(* Device/PLC Logic/Application/04_VISU/AdapterVisu/FB_VisualizationAdapter *)
(* ------------------------------------------------------------ *)
METHOD M3_UpdateSimulatorGreen : BOOL
VAR_INPUT
	minaxGreenLamps : T_aaxPhysTrafficLightsOnLanes_BOOL;			// --- Green lamps of traffic lights ---
END_VAR

(* --- Implementation M3_UpdateSimulatorGreen --- *)
	// --- Green lamps of traffic lights ---
	GVL_SimulationConfig.gstLaneTrafficParameters[E_TrafficLane.Nr1].xGreenIsOn	 := minaxGreenLamps[E_TrafficLane.Nr1][E_PhysTrafficLightsInLane.Nr1];
	GVL_SimulationConfig.gstLaneTrafficParameters[E_TrafficLane.Nr2].xGreenIsOn	 := minaxGreenLamps[E_TrafficLane.Nr2][E_PhysTrafficLightsInLane.Nr1];
	GVL_SimulationConfig.gstLaneTrafficParameters[E_TrafficLane.Nr3].xGreenIsOn	 := minaxGreenLamps[E_TrafficLane.Nr3][E_PhysTrafficLightsInLane.Nr1];
	GVL_SimulationConfig.gstLaneTrafficParameters[E_TrafficLane.Nr4].xGreenIsOn	 := minaxGreenLamps[E_TrafficLane.Nr4][E_PhysTrafficLightsInLane.Nr1];
	GVL_SimulationConfig.gstLaneTrafficParameters[E_TrafficLane.Nr5].xGreenIsOn	 := minaxGreenLamps[E_TrafficLane.Nr5][E_PhysTrafficLightsInLane.Nr1];
	GVL_SimulationConfig.gstLaneTrafficParameters[E_TrafficLane.Nr6].xGreenIsOn	 := minaxGreenLamps[E_TrafficLane.Nr6][E_PhysTrafficLightsInLane.Nr1];
	GVL_SimulationConfig.gstLaneTrafficParameters[E_TrafficLane.Nr7].xGreenIsOn	 := minaxGreenLamps[E_TrafficLane.Nr7][E_PhysTrafficLightsInLane.Nr1];
	GVL_SimulationConfig.gstLaneTrafficParameters[E_TrafficLane.Nr8].xGreenIsOn	 := minaxGreenLamps[E_TrafficLane.Nr8][E_PhysTrafficLightsInLane.Nr1];
	GVL_SimulationConfig.gstLaneTrafficParameters[E_TrafficLane.Nr9].xGreenIsOn	 := minaxGreenLamps[E_TrafficLane.Nr9][E_PhysTrafficLightsInLane.Nr1];
	GVL_SimulationConfig.gstLaneTrafficParameters[E_TrafficLane.Nr10].xGreenIsOn := minaxGreenLamps[E_TrafficLane.Nr10][E_PhysTrafficLightsInLane.Nr1];