
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_6000_OperationalSettingsViewModel *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/2_SettingsManager/FB_6000_OperationalSettingsViewModel *)
(* ============================================================ *)
(*==========================================================================
	Functional Block: FB_6000_OperationalSettingsViewModel
	
	PURPOSE:
	Serves as a view model for the operational settings (auto-requests,
	manual overrides) for a specific pedestrian crossing. It maps the HMI 
	interface actions to the internal configuration structures.
	
	WHY IT EXISTS (ARCHITECTURAL DECISION):
	Separates the UI/HMI data representation from the core controller logic
	and the main settings manager. By using properties, it provides controlled 
	access (getter/setter) to the individual settings fields, ensuring that
	changes are correctly detected and signaled via the qxImpValueChanged pulse.
==========================================================================*)
FUNCTION_BLOCK FB_6000_OperationalSettingsViewModel

VAR_INPUT
	ineMijIndex : E_PedestrianCrossing;
END_VAR

VAR_OUTPUT
	qxImpValueChanged : BOOL := FALSE;
END_VAR

(* --- Implementation FB_6000_OperationalSettingsViewModel --- *)
qxImpValueChanged := FALSE;

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: P10_ScheduleAutoRequestSwitch *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/2_SettingsManager/FB_6000_OperationalSettingsViewModel/FB_6000_OperationalSettingsViewModel *)
(* ------------------------------------------------------------ *)
///DECLARATION_P10_ScheduleAutoRequestSwitch
PROPERTY P10_ScheduleAutoRequestSwitch : BOOL

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: P20_ScheduleAutoRequestStartTime *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/2_SettingsManager/FB_6000_OperationalSettingsViewModel/FB_6000_OperationalSettingsViewModel *)
(* ------------------------------------------------------------ *)
///DECLARATION_P20_ScheduleAutoRequestStartTime
PROPERTY P20_ScheduleAutoRequestStartTime : TOD

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: P30_ScheduleAutoRequestFinishTime *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/2_SettingsManager/FB_6000_OperationalSettingsViewModel/FB_6000_OperationalSettingsViewModel *)
(* ------------------------------------------------------------ *)
///DECLARATION_P3_ChasuStartuAvtoZapytuZaRozladom
PROPERTY P30_ScheduleAutoRequestFinishTime : TOD

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: P40_DispatcherManualAutoRequestSwitch *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/2_SettingsManager/FB_6000_OperationalSettingsViewModel/FB_6000_OperationalSettingsViewModel *)
(* ------------------------------------------------------------ *)
///DECLARATION_P40_DispatcherManualAutoRequestSwitch
PROPERTY P40_DispatcherManualAutoRequestSwitch : BOOL