
(* ============================================================ *)
(* POU/FB/DUT/GVL: GVL_AdaptVizu *)
(* Device/PLC Logic/Application/04_VISU/AdapterVisu *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT/GVL: GVL_AdaptVizu
	
	PURPOSE:
	Global Variable List acting as an adapter/bridge between the 
	Visualization (HMI) elements and physical/simulated Inputs/Outputs.
	It maps specific visualization tags to the corresponding physical 
	addresses (e.g., %IX, %QX) of the controller.
==================================================================== *)
{attribute 'qualified_only'}
VAR_GLOBAL
// --- INPUTS ---
	// --- Buttons at pedestrian crossing 1p ---
	gvisu_xPedButton_1_1 (* AT %IX1.0 *) : BOOL;
	gvisu_xPedButton_1_2 (* AT %IX1.1 *) : BOOL;
	gvisu_xPedButton_1_3 (* AT %IX1.2 *) : BOOL;
	gvisu_xPedButton_1_4 (* AT %IX1.3 *) : BOOL;
	gvisu_xPedButton_1_5 (* AT %IX1.4 *) : BOOL;
	gvisu_xPedButton_1_6 (* AT %IX1.5 *) : BOOL;
	
	// --- Buttons at pedestrian crossing 2p ---	
	gvisu_xPedButton_2_1 (* AT %IX2.0 *) : BOOL;
	gvisu_xPedButton_2_2 (* AT %IX2.1 *) : BOOL;
	gvisu_xPedButton_2_3 (* AT %IX2.2 *) : BOOL;
	gvisu_xPedButton_2_4 (* AT %IX2.3 *) : BOOL;
	gvisu_xPedButton_2_5 (* AT %IX2.4 *) : BOOL;
	gvisu_xPedButton_2_6 (* AT %IX2.5 *) : BOOL;
	
	// --- Buttons at pedestrian crossing 3p ---
	gvisu_xPedButton_3_1 (* AT %IX3.0 *) : BOOL;
	gvisu_xPedButton_3_2 (* AT %IX3.1 *) : BOOL;
	gvisu_xPedButton_3_3 (* AT %IX3.2 *) : BOOL;
	gvisu_xPedButton_3_4 (* AT %IX3.3 *) : BOOL;
	gvisu_xPedButton_3_5 (* AT %IX3.4 *) : BOOL;
	gvisu_xPedButton_3_6 (* AT %IX3.5 *) : BOOL;
	
	// --- Buttons at pedestrian crossing 4p ---
    gvisu_xPedButton_4_1 (* AT %IX4.0 *) : BOOL;
	gvisu_xPedButton_4_2 (* AT %IX4.1 *) : BOOL;
	gvisu_xPedButton_4_3 (* AT %IX4.2 *) : BOOL;
	gvisu_xPedButton_4_4 (* AT %IX4.3 *) : BOOL;
	gvisu_xPedButton_4_5 (* AT %IX4.4 *) : BOOL;
	gvisu_xPedButton_4_6 (* AT %IX4.5 *) : BOOL;

// --- OUTPUTS ---	
	// --- Red lamps of traffic lights ---
	gvisu_xRedTrLamp_1_1    (* AT %QX0.0 *) : BOOL;
	gvisu_xRedTrLamp_1_2    (* AT %QX0.1 *) : BOOL;
	gvisu_xRedTrLamp_2_1    (* AT %QX0.2 *) : BOOL;
	gvisu_xRedTrLamp_2_2    (* AT %QX0.3 *) : BOOL;
	gvisu_xRedTrLamp_3_1    (* AT %QX0.4 *) : BOOL;
	gvisu_xRedTrLamp_3_2    (* AT %QX0.5 *) : BOOL;
	gvisu_xRedTrLamp_4_1    (* AT %QX0.6 *) : BOOL;
	gvisu_xRedTrLamp_4_2    (* AT %QX0.7 *) : BOOL;
	gvisu_xRedTrLamp_5_1    (* AT %QX1.0 *) : BOOL;
	gvisu_xRedTrLamp_5_2    (* AT %QX1.1 *) : BOOL;
	gvisu_xRedTrLamp_6_1    (* AT %QX1.2 *) : BOOL;
	gvisu_xRedTrLamp_6_2    (* AT %QX1.3 *) : BOOL;
	gvisu_xRedTrLamp_7_1    (* AT %QX1.4 *) : BOOL;
	gvisu_xRedTrLamp_7_2    (* AT %QX1.5 *) : BOOL;
	gvisu_xRedTrLamp_8_1    (* AT %QX1.6 *) : BOOL;
	gvisu_xRedTrLamp_8_2    (* AT %QX1.7 *) : BOOL;
	gvisu_xRedTrLamp_9_1    (* AT %QX2.0 *) : BOOL;
	gvisu_xRedTrLamp_9_2    (* AT %QX2.1 *) : BOOL;
	gvisu_xRedTrLamp_10_1   (* AT %QX2.2 *) : BOOL;
	gvisu_xRedTrLamp_10_2   (* AT %QX2.3 *) : BOOL;
	// --- Yellow lamps of traffic lights ---
	gvisu_xYellowTrLamp_1_1 (* AT %QX2.4 *) : BOOL;
	gvisu_xYellowTrLamp_1_2 (* AT %QX2.5 *) : BOOL;
	gvisu_xYellowTrLamp_2_1 (* AT %QX2.6 *) : BOOL;
	gvisu_xYellowTrLamp_2_2 (* AT %QX2.7 *) : BOOL;
	gvisu_xYellowTrLamp_3_1 (* AT %QX3.0 *) : BOOL;
	gvisu_xYellowTrLamp_3_2 (* AT %QX3.1 *) : BOOL;
	gvisu_xYellowTrLamp_4_1 (* AT %QX3.2 *) : BOOL;
	gvisu_xYellowTrLamp_4_2 (* AT %QX3.3 *) : BOOL;
	gvisu_xYellowTrLamp_5_1 (* AT %QX3.4 *) : BOOL;
	gvisu_xYellowTrLamp_5_2 (* AT %QX3.5 *) : BOOL;
	gvisu_xYellowTrLamp_6_1 (* AT %QX3.6 *) : BOOL;
	gvisu_xYellowTrLamp_6_2 (* AT %QX3.7 *) : BOOL;
	gvisu_xYellowTrLamp_7_1 (* AT %QX4.0 *) : BOOL;
	gvisu_xYellowTrLamp_7_2 (* AT %QX4.1 *) : BOOL;
	gvisu_xYellowTrLamp_8_1 (* AT %QX4.2 *) : BOOL;
	gvisu_xYellowTrLamp_8_2 (* AT %QX4.3 *) : BOOL;
	gvisu_xYellowTrLamp_9_1 (* AT %QX4.4 *) : BOOL;
	gvisu_xYellowTrLamp_9_2 (* AT %QX4.5 *) : BOOL;
	gvisu_xYellowTrLamp_10_1 (* AT %QX4.6 *) : BOOL;
	gvisu_xYellowTrLamp_10_2 (* AT %QX4.7 *) : BOOL;
	// --- Green lamps of traffic lights ---
	gvisu_xGreenTrLamp_1_1  (* AT %QX5.0 *) : BOOL;
	gvisu_xGreenTrLamp_1_2  (* AT %QX5.1 *) : BOOL;
	gvisu_xGreenTrLamp_2_1  (* AT %QX5.2 *) : BOOL;
	gvisu_xGreenTrLamp_2_2  (* AT %QX5.3 *) : BOOL;
	gvisu_xGreenTrLamp_3_1  (* AT %QX5.4 *) : BOOL;
	gvisu_xGreenTrLamp_3_2  (* AT %QX5.5 *) : BOOL;
	gvisu_xGreenTrLamp_4_1  (* AT %QX5.6 *) : BOOL;
	gvisu_xGreenTrLamp_4_2  (* AT %QX5.7 *) : BOOL;
	gvisu_xGreenTrLamp_5_1  (* AT %QX6.0 *) : BOOL;
	gvisu_xGreenTrLamp_5_2  (* AT %QX6.1 *) : BOOL;
	gvisu_xGreenTrLamp_6_1  (* AT %QX6.2 *) : BOOL;
	gvisu_xGreenTrLamp_6_2  (* AT %QX6.3 *) : BOOL;
	gvisu_xGreenTrLamp_7_1  (* AT %QX6.4 *) : BOOL;
	gvisu_xGreenTrLamp_7_2  (* AT %QX6.5 *) : BOOL;
	gvisu_xGreenTrLamp_8_1  (* AT %QX6.6 *) : BOOL;
	gvisu_xGreenTrLamp_8_2  (* AT %QX6.7 *) : BOOL;
	gvisu_xGreenTrLamp_9_1  (* AT %QX7.0 *) : BOOL;
	gvisu_xGreenTrLamp_9_2  (* AT %QX7.1 *) : BOOL;
	gvisu_xGreenTrLamp_10_1 (* AT %QX7.2 *) : BOOL;
	gvisu_xGreenTrLamp_10_2 (* AT %QX7.3 *) : BOOL;

	// --- Physical outputs (pedestrian, declared separately) ---
	// --- Red lamps of pedestrian traffic lights ---
	gvisu_xRedPedLamp_1p_1 (* AT %QX7.4 *) : BOOL;
	gvisu_xRedPedLamp_1p_2 (* AT %QX7.5 *) : BOOL;
	gvisu_xRedPedLamp_1p_3 (* AT %QX7.6 *) : BOOL;
	gvisu_xRedPedLamp_1p_4 (* AT %QX7.7 *) : BOOL;
	
	gvisu_xRedBikeLamp_1p_1 (* AT %QX8.0 *) : BOOL;
	gvisu_xRedBikeLamp_1p_2 (* AT %QX8.1 *) : BOOL;
	gvisu_xRedBikeLamp_1p_3 (* AT %QX8.2 *) : BOOL;
	gvisu_xRedBikeLamp_1p_4 (* AT %QX8.3 *) : BOOL;
	
	gvisu_xRedPedLamp_2p_1 (* AT %QX8.4 *) : BOOL;
	gvisu_xRedPedLamp_2p_2 (* AT %QX8.5 *) : BOOL;
	gvisu_xRedPedLamp_2p_3 (* AT %QX8.6 *) : BOOL;
	gvisu_xRedPedLamp_2p_4 (* AT %QX8.7 *) : BOOL;
	
	gvisu_xRedBikeLamp_2p_1 (* AT %QX9.0 *) : BOOL;
	gvisu_xRedBikeLamp_2p_2 (* AT %QX9.1 *) : BOOL;
	gvisu_xRedBikeLamp_2p_3 (* AT %QX9.2 *) : BOOL;
	gvisu_xRedBikeLamp_2p_4 (* AT %QX9.3 *) : BOOL;
	
	gvisu_xRedPedLamp_3p_1 (* AT %QX9.4 *) : BOOL;
	gvisu_xRedPedLamp_3p_2 (* AT %QX9.5 *) : BOOL;
	gvisu_xRedPedLamp_3p_3 (* AT %QX9.6 *) : BOOL;
	gvisu_xRedPedLamp_3p_4 (* AT %QX9.7 *) : BOOL;
	
	gvisu_xRedBikeLamp_3p_1 (* AT %QX10.0 *) : BOOL;
	gvisu_xRedBikeLamp_3p_2 (* AT %QX10.1 *) : BOOL;
	gvisu_xRedBikeLamp_3p_3 (* AT %QX10.2 *) : BOOL;
	gvisu_xRedBikeLamp_3p_4 (* AT %QX10.3 *) : BOOL;
	
	gvisu_xRedPedLamp_4p_1 (* AT %QX10.4 *) : BOOL;
	gvisu_xRedPedLamp_4p_2 (* AT %QX10.5 *) : BOOL;
	gvisu_xRedPedLamp_4p_3 (* AT %QX10.6 *) : BOOL;
	gvisu_xRedPedLamp_4p_4 (* AT %QX10.7 *) : BOOL;
	
	gvisu_xRedBikeLamp_4p_1 (* AT %QX11.0 *) : BOOL;
	gvisu_xRedBikeLamp_4p_2 (* AT %QX11.1 *) : BOOL;
	gvisu_xRedBikeLamp_4p_3 (* AT %QX11.2 *) : BOOL;
	gvisu_xRedBikeLamp_4p_4 (* AT %QX11.3 *) : BOOL;
	
	// --- Green lamps of pedestrian traffic lights ---
	gvisu_xGreenPedLamp_1p_1 (* AT %QX11.4 *) : BOOL;
	gvisu_xGreenPedLamp_1p_2 (* AT %QX11.5 *) : BOOL;
	gvisu_xGreenPedLamp_1p_3 (* AT %QX11.6 *) : BOOL;
	gvisu_xGreenPedLamp_1p_4 (* AT %QX11.7 *) : BOOL;
	
	gvisu_xGreenBikeLamp_1p_1 (* AT %QX12.0 *) : BOOL;
	gvisu_xGreenBikeLamp_1p_2 (* AT %QX12.1 *) : BOOL;
	gvisu_xGreenBikeLamp_1p_3 (* AT %QX12.2 *) : BOOL;
	gvisu_xGreenBikeLamp_1p_4 (* AT %QX12.3 *) : BOOL;
	
	gvisu_xGreenPedLamp_2p_1 (* AT %QX12.4 *) : BOOL;
	gvisu_xGreenPedLamp_2p_2 (* AT %QX12.5 *) : BOOL;
	gvisu_xGreenPedLamp_2p_3 (* AT %QX12.6 *) : BOOL;
	gvisu_xGreenPedLamp_2p_4 (* AT %QX12.7 *) : BOOL;
	
	gvisu_xGreenBikeLamp_2p_1 (* AT %QX13.0 *) : BOOL;
	gvisu_xGreenBikeLamp_2p_2 (* AT %QX13.1 *) : BOOL;
	gvisu_xGreenBikeLamp_2p_3 (* AT %QX13.2 *) : BOOL;
	gvisu_xGreenBikeLamp_2p_4 (* AT %QX13.3 *) : BOOL;
	
	gvisu_xGreenPedLamp_3p_1 (* AT %QX13.4 *) : BOOL;
	gvisu_xGreenPedLamp_3p_2 (* AT %QX13.5 *) : BOOL;
	gvisu_xGreenPedLamp_3p_3 (* AT %QX13.6 *) : BOOL;
	gvisu_xGreenPedLamp_3p_4 (* AT %QX13.7 *) : BOOL;
	
	gvisu_xGreenBikeLamp_3p_1 (* AT %QX14.0 *) : BOOL;
	gvisu_xGreenBikeLamp_3p_2 (* AT %QX14.1 *) : BOOL;
	gvisu_xGreenBikeLamp_3p_3 (* AT %QX14.2 *) : BOOL;
	gvisu_xGreenBikeLamp_3p_4 (* AT %QX14.3 *) : BOOL;
	
	gvisu_xGreenPedLamp_4p_1 (* AT %QX14.4 *) : BOOL;
	gvisu_xGreenPedLamp_4p_2 (* AT %QX14.5 *) : BOOL;
	gvisu_xGreenPedLamp_4p_3 (* AT %QX14.6 *) : BOOL;
	gvisu_xGreenPedLamp_4p_4 (* AT %QX14.7 *) : BOOL;
	
	gvisu_xGreenBikeLamp_4p_1 (* AT %QX15.0 *) : BOOL;
	gvisu_xGreenBikeLamp_4p_2 (* AT %QX15.1 *) : BOOL;
	gvisu_xGreenBikeLamp_4p_3 (* AT %QX15.2 *) : BOOL;
	gvisu_xGreenBikeLamp_4p_4 (* AT %QX15.3 *) : BOOL;
	
	// --- Acoustic speakers at pedestrian crossings ---
	gvisu_xPedCrossingSpeaker_1p (* AT %QX15.4 *) : BOOL;
	gvisu_xPedCrossingSpeaker_2p (* AT %QX15.5 *) : BOOL;
	gvisu_xPedCrossingSpeaker_3p (* AT %QX15.6 *) : BOOL;
	gvisu_xPedCrossingSpeaker_4p (* AT %QX15.7 *) : BOOL;

	// --- LEDs of pedestrian buttons ---
	gvisu_xPedLED_1_1 (* AT %QX16.0 *) : BOOL;
	gvisu_xPedLED_1_2 (* AT %QX16.1 *) : BOOL;
	gvisu_xPedLED_1_3 (* AT %QX16.2 *) : BOOL;
	gvisu_xPedLED_1_4 (* AT %QX16.3 *) : BOOL;
	gvisu_xPedLED_1_5 (* AT %QX16.4 *) : BOOL;
	gvisu_xPedLED_1_6 (* AT %QX16.5 *) : BOOL;
	
	gvisu_xPedLED_2_1 (* AT %QX16.6 *) : BOOL;
	gvisu_xPedLED_2_2 (* AT %QX16.7 *) : BOOL;
	gvisu_xPedLED_2_3 (* AT %QX17.0 *) : BOOL;
	gvisu_xPedLED_2_4 (* AT %QX17.1 *) : BOOL;
	gvisu_xPedLED_2_5 (* AT %QX17.2 *) : BOOL;
	gvisu_xPedLED_2_6 (* AT %QX17.3 *) : BOOL;
	
	gvisu_xPedLED_3_1 (* AT %QX17.4 *) : BOOL;
	gvisu_xPedLED_3_2 (* AT %QX17.5 *) : BOOL;
	gvisu_xPedLED_3_3 (* AT %QX17.6 *) : BOOL;
	gvisu_xPedLED_3_4 (* AT %QX17.7 *) : BOOL;
	gvisu_xPedLED_3_5 (* AT %QX18.0 *) : BOOL;
	gvisu_xPedLED_3_6 (* AT %QX18.1 *) : BOOL;
	
	gvisu_xPedLED_4_1 (* AT %QX18.2 *) : BOOL;
	gvisu_xPedLED_4_2 (* AT %QX18.3 *) : BOOL;
	gvisu_xPedLED_4_3 (* AT %QX18.4 *) : BOOL;
	gvisu_xPedLED_4_4 (* AT %QX18.5 *) : BOOL;
	gvisu_xPedLED_4_5 (* AT %QX18.6 *) : BOOL;
	gvisu_xPedLED_4_6 (* AT %QX18.7 *) : BOOL;

	gvisu_todSysTime			: TOD;
	
	gvisu_xScheduleRequest_1p	: BOOL;
	gvisu_xScheduleRequest_2p	: BOOL;
	gvisu_xScheduleRequest_3p	: BOOL;
	gvisu_xScheduleRequest_4p	: BOOL;

END_VAR