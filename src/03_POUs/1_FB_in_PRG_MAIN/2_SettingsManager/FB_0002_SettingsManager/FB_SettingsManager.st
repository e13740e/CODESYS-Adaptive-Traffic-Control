
(* ============================================================ *)
(* POU/FB/DUT/GVL: FB_SettingsManager *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/2_SettingsManager/FB_0002_SettingsManager *)
(* ============================================================ *)
(*==========================================================================
	Functional Block: FB_SettingsManager
	
	PURPOSE:
	Manages the system configuration, handles user modifications via a 
	temporary edit buffer (HMI), validates changes, and safely applies 
	them to the operational (private) configuration.
	
	WHY IT EXISTS (ARCHITECTURAL DECISION):
	Centralizes all configuration changes and validation logic to prevent 
	invalid settings from breaking the traffic controller. It encapsulates 
	the complex state machine for change detection, user confirmation 
	(saving/canceling), and inactivity timeouts, ensuring that only 
	fully valid and confirmed parameters are applied to the active system.
==========================================================================*)
FUNCTION_BLOCK FB_SettingsManager
VAR_OUTPUT
	qtActiveTimerRemainingSec			: TIME;
	qsActiveTimerMessage				: STRING(255);
	qxActiveTimer						: BOOL;
END_VAR
VAR
	_afbPropertyIndexer	 			: ARRAY[E_PedestrianCrossing.Nr1..E_PedestrianCrossing.Nr4] OF FB_6000_OperationalSettingsViewModel;
	_stPrivateEditBuffer 			: ST_SystemConfiguration;
	_stVisuHMIEditBuffer 			: ST_SystemConfiguration;
	_xLoadingInitialized			: BOOL := FALSE;
	
	_xSaveChangesButtonON				: BOOL;
	_xResetChangesButtonON				: BOOL;
	
	_rtrSaveChangesPressTrigger		: R_TRIG;			
	_rtrResetChangesPressTrigger	: R_TRIG;	
	_xChangesCanceled					: BOOL := FALSE;
	
	_dwCrcEditBufferPrivat					: DWORD;
	_dwCrcEditBufferVisuHMI					: DWORD;
    _dwCrcEditBufferVisuHMI_Old				: DWORD;
    _rtrVisuHMIEditBufferCrcChangeTrigger	: R_TRIG;

	_tInactivityTime						: TIME := T#20S;
	_tonInactivityTimer						: TON;
	
	_tMsgTimeAfterSave						: TIME := T#7S; 
	_tonMsgTimerAfterSave					: TON;
	
	_tMsgTimeAfterChangesCancel				: TIME := T#4S;
	_tonMsgTimerAfterChangesCancel			: TON;
	_stChangesDetection						: ST_ChangeDetection;

	_sGeneralValidationMessage			: STRING(255);
	_stValidation 						: ST_Validation;
	
	_eManagerStatus						: E_SettingsManagerStates;
	_eManagerStatusPrevCycle			: E_SettingsManagerStates;
	_ePrevManagerStatus					: E_SettingsManagerStates;
	
	_eStatTrPhaseIter					: E_StaticTrafficPhase;
	_eProlongationCoefIter				: E_StaticTrPhaseGreenExtensionCoefficient;	
	_ePedCrossingIter					: E_PedestrianCrossing;
	_eTrLaneIter						: E_TrafficLane;
	_eRefObjectIter						: E_ReferenceObject;
	_eProlongationThresholdsIter		: E_StaticTrPhaseLoadThreshold;
	_eGeneralValidationStatus 			: E_ValidationStates;

    _xIsLanguage_EN		: BOOL;
    _xIsLanguage_DE		: BOOL;
    _xIsLanguage_PL		: BOOL;
	_xIsLanguage_UK		: BOOL;
END_VAR

(* --- Implementation FB_SettingsManager --- *)
IF NOT _xLoadingInitialized THEN	
	_stPrivateEditBuffer		:= GVL_SystemConfiguration.gstConfiguration;
	_stVisuHMIEditBuffer		:= _stPrivateEditBuffer;
	_dwCrcEditBufferVisuHMI_Old	:= MEM.CRC32(pMemoryBlock := ADR(_stVisuHMIEditBuffer), uiLength := UDINT_TO_UINT(SIZEOF(_stVisuHMIEditBuffer)));
	_xLoadingInitialized		:= TRUE;
	_eManagerStatus				:= E_SettingsManagerStates.Idle;
	_xIsLanguage_EN				:= TRUE;	
END_IF
	
															// Inactivity Processing
															// 1. Calculate CRC for the current state of the HMI buffer
	_dwCrcEditBufferVisuHMI := MEM.CRC32(
								pMemoryBlock := ADR(_stVisuHMIEditBuffer),
								uiLength := UDINT_TO_UINT(SIZEOF(_stVisuHMIEditBuffer))		);	
	_dwCrcEditBufferPrivat := MEM.CRC32(
								pMemoryBlock := ADR(_stPrivateEditBuffer),
								uiLength := UDINT_TO_UINT(SIZEOF(_stPrivateEditBuffer))		);
	
															// 2. Trigger for making a change by comparing the CRC of the HMI buffer in the current and previous cycle 
	_rtrVisuHMIEditBufferCrcChangeTrigger( 						// Trigger for making a change by the Operator (compare current CRC with CRC from previous cycle)
		CLK := (_dwCrcEditBufferVisuHMI <> _dwCrcEditBufferVisuHMI_Old) AND NOT _xChangesCanceled);
		
	_xChangesCanceled := FALSE;
	
															
	_dwCrcEditBufferVisuHMI_Old := _dwCrcEditBufferVisuHMI;	// 3. Save current CRC for the next cycle
	
															// Triggers of active operator action:
	_rtrSaveChangesPressTrigger(CLK := _xSaveChangesButtonON); 	// Trigger for pressing SAVE CHANGES button
	_rtrResetChangesPressTrigger(CLK := _xResetChangesButtonON);// Trigger for pressing CANCEL CHANGES button

						
CASE _eManagerStatus OF									// State machine for processing critical changes
							
	
	E_SettingsManagerStates.Idle:							// Waiting state without any changes
	
		IF _tonMsgTimerAfterChangesCancel.Q THEN
			_tonMsgTimerAfterChangesCancel(IN := FALSE);
		ELSIF (_ePrevManagerStatus = E_SettingsManagerStates.ChangesCancelled) AND (_tonMsgTimerAfterChangesCancel.IN) THEN
			_tonMsgTimerAfterChangesCancel(IN := TRUE);
		END_IF		
		
		IF _rtrVisuHMIEditBufferCrcChangeTrigger.Q THEN
			M10_DetectChanges();
			_eManagerStatus := E_SettingsManagerStates.InactivityAfterChange;
				IF _tonMsgTimerAfterChangesCancel.IN THEN
					_tonMsgTimerAfterChangesCancel(IN := FALSE);
				END_IF
		END_IF		
					
							
	E_SettingsManagerStates.InactivityAfterChange:			// State after made and unconfirmed changes 
		_tonInactivityTimer(IN := NOT _rtrVisuHMIEditBufferCrcChangeTrigger.Q, PT := _tInactivityTime);		
		
		IF _rtrVisuHMIEditBufferCrcChangeTrigger.Q THEN
			M10_DetectChanges();
		END_IF		
		
		IF  _rtrSaveChangesPressTrigger.Q THEN
			_tonInactivityTimer(IN := FALSE);			
			_eManagerStatus := E_SettingsManagerStates.ValidationSaveError;
			
		ELSIF _rtrResetChangesPressTrigger.Q OR _tonInactivityTimer.Q THEN
			_tonInactivityTimer(IN := FALSE);
			_eManagerStatus := E_SettingsManagerStates.ChangesCancelled;			

		END_IF
	
	
	E_SettingsManagerStates.ValidationSaveError:
		M21_Validate();

		IF M22_SaveValidConfig() THEN
			_eManagerStatus := E_SettingsManagerStates.ChangesSaved;
		ELSE
			_eManagerStatus := E_SettingsManagerStates.InactivityAfterChange;
 		END_IF
		
		
	E_SettingsManagerStates.ChangesSaved:
		_tonMsgTimerAfterSave(IN := TRUE, PT := _tMsgTimeAfterSave);			

		IF _tonMsgTimerAfterSave.Q THEN
			M40_ClearValidationMessages();
			_tonMsgTimerAfterSave(IN := FALSE);
			_eManagerStatus := E_SettingsManagerStates.Idle;

		ELSIF _rtrVisuHMIEditBufferCrcChangeTrigger.Q THEN
			M40_ClearValidationMessages();
			_tonMsgTimerAfterSave(IN := FALSE);
			M10_DetectChanges();
			_eManagerStatus := E_SettingsManagerStates.InactivityAfterChange;
		END_IF


	E_SettingsManagerStates.ChangesCancelled:
		_stVisuHMIEditBuffer	:= _stPrivateEditBuffer;
		_eManagerStatus		:= E_SettingsManagerStates.Idle;
		_xChangesCanceled		:= TRUE;
		M40_ClearValidationMessages();
		_tonMsgTimerAfterChangesCancel(IN := TRUE, PT := _tMsgTimeAfterChangesCancel);
END_CASE

IF 	_eManagerStatusPrevCycle <> _eManagerStatus THEN
	_ePrevManagerStatus := _eManagerStatusPrevCycle;
END_IF
			
															// Logic for the General Countdown Timer
	IF (_tonInactivityTimer.IN) AND (_eManagerStatus = E_SettingsManagerStates.InactivityAfterChange) AND _dwCrcEditBufferPrivat <> _dwCrcEditBufferVisuHMI THEN
		qtActiveTimerRemainingSec	:= _tonInactivityTimer.PT - _tonInactivityTimer.ET;
			IF _ePrevManagerStatus = E_SettingsManagerStates.ValidationSaveError THEN
				qsActiveTimerMessage		:= GVL_ValidationCompletionMessage.gasForTimings[E_SettingsManagerStates.ValidationSaveError];
			ELSE
				qsActiveTimerMessage		:= GVL_ValidationCompletionMessage.gasForTimings[E_SettingsManagerStates.InactivityAfterChange];
			END_IF	
		qxActiveTimer := TRUE;
	ELSIF (_tonMsgTimerAfterSave.IN) AND (_eManagerStatus = E_SettingsManagerStates.ChangesSaved) THEN
		qtActiveTimerRemainingSec	:= _tonMsgTimerAfterSave.PT - _tonMsgTimerAfterSave.ET;
		qsActiveTimerMessage		:= GVL_ValidationCompletionMessage.gasForTimings[E_SettingsManagerStates.ChangesSaved];
		qxActiveTimer := TRUE;
	ELSIF _tonMsgTimerAfterChangesCancel.IN THEN
		qtActiveTimerRemainingSec	:= _tonMsgTimerAfterChangesCancel.PT - _tonMsgTimerAfterChangesCancel.ET;
		qsActiveTimerMessage		:= GVL_ValidationCompletionMessage.gasForTimings[E_SettingsManagerStates.ChangesCancelled];
		qxActiveTimer := TRUE;
	ELSE
		qtActiveTimerRemainingSec	:= T#0S;
		qsActiveTimerMessage		:= GVL_ValidationCompletionMessage.gasForTimings[E_SettingsManagerStates.Idle];
		qxActiveTimer := FALSE;
		
	END_IF
															
	FOR _ePedCrossingIter := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO	// Operational changes update
		_afbPropertyIndexer[_ePedCrossingIter](ineMijIndex := _ePedCrossingIter);
		
		IF _afbPropertyIndexer[_ePedCrossingIter].qxImpValueChanged THEN
			GVL_SystemConfiguration.guiOperationalSettingsChangesCounter := GVL_SystemConfiguration.guiOperationalSettingsChangesCounter + 1;
		END_IF
	END_FOR

_eManagerStatusPrevCycle := _eManagerStatus;

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M10_DetectChanges *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/2_SettingsManager/FB_0002_SettingsManager/FB_SettingsManager *)
(* ------------------------------------------------------------ *)
METHOD M10_DetectChanges

(* --- Implementation M10_DetectChanges --- *)
FOR _eStatTrPhaseIter := E_StaticTrafficPhase.F1 TO E_StaticTrafficPhase.F4 DO
	IF _stVisuHMIEditBuffer.stStaticTrPhases.astTimings[_eStatTrPhaseIter].tGreen <> _stPrivateEditBuffer.stStaticTrPhases.astTimings[_eStatTrPhaseIter].tGreen THEN
		_stChangesDetection.stChangeDetectionStates.axStaticTrPhaseGreenTimings[_eStatTrPhaseIter] := TRUE;
		_stChangesDetection.stWidgetBackgroundColors.adwStaticTrPhaseGreenTimings[_eStatTrPhaseIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.InactivityAfterChange];
	ELSIF _stVisuHMIEditBuffer.stStaticTrPhases.astTimings[_eStatTrPhaseIter].tGreen = _stPrivateEditBuffer.stStaticTrPhases.astTimings[_eStatTrPhaseIter].tGreen AND _stChangesDetection.stChangeDetectionStates.axStaticTrPhaseGreenTimings[_eStatTrPhaseIter] THEN
		_stChangesDetection.stChangeDetectionStates.axStaticTrPhaseGreenTimings[_eStatTrPhaseIter] := FALSE;
		_stValidation.stValidationMessages.asStaticTrPhaseGreenTimings[_eStatTrPhaseIter] := GVL_ValidationCompletionMessage.gasSingleField[E_SettingsManagerStates.Idle];
	END_IF
END_FOR

FOR _eStatTrPhaseIter := E_StaticTrafficPhase.F1 TO E_StaticTrafficPhase.F4 DO
	FOR _eProlongationCoefIter := E_StaticTrPhaseGreenExtensionCoefficient.Standard TO E_StaticTrPhaseGreenExtensionCoefficient.Maximum DO

		IF 	   _stVisuHMIEditBuffer.stStaticTrPhases.astGreenExtensionCoeff[_eStatTrPhaseIter][_eProlongationCoefIter].iFractionNumerator <> _stPrivateEditBuffer.stStaticTrPhases.astGreenExtensionCoeff[_eStatTrPhaseIter][_eProlongationCoefIter].iFractionNumerator
			OR _stVisuHMIEditBuffer.stStaticTrPhases.astGreenExtensionCoeff[_eStatTrPhaseIter][_eProlongationCoefIter].iFractionDenominator  <> _stPrivateEditBuffer.stStaticTrPhases.astGreenExtensionCoeff[_eStatTrPhaseIter][_eProlongationCoefIter].iFractionDenominator THEN
					_stChangesDetection.stChangeDetectionStates.aaxStaticTrPhaseGreenTimingsExtensionCoeffs[_eStatTrPhaseIter][_eProlongationCoefIter] := TRUE;
					_stChangesDetection.stWidgetBackgroundColors.aadwStaticTrPhaseGreenTimingsExtensionCoeffs[_eStatTrPhaseIter][_eProlongationCoefIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.InactivityAfterChange];

		ELSIF  	_stVisuHMIEditBuffer.stStaticTrPhases.astGreenExtensionCoeff[_eStatTrPhaseIter][_eProlongationCoefIter].iFractionNumerator = _stPrivateEditBuffer.stStaticTrPhases.astGreenExtensionCoeff[_eStatTrPhaseIter][_eProlongationCoefIter].iFractionNumerator
			AND  _stVisuHMIEditBuffer.stStaticTrPhases.astGreenExtensionCoeff[_eStatTrPhaseIter][_eProlongationCoefIter].iFractionDenominator  = _stPrivateEditBuffer.stStaticTrPhases.astGreenExtensionCoeff[_eStatTrPhaseIter][_eProlongationCoefIter].iFractionDenominator
			AND _stChangesDetection.stChangeDetectionStates.aaxStaticTrPhaseGreenTimingsExtensionCoeffs[_eStatTrPhaseIter][_eProlongationCoefIter] THEN
					_stChangesDetection.stChangeDetectionStates.aaxStaticTrPhaseGreenTimingsExtensionCoeffs[_eStatTrPhaseIter][_eProlongationCoefIter] := FALSE;
					_stValidation.stValidationMessages.aasStaticTrPhaseGreenTimingsExtensionCoeffs[_eStatTrPhaseIter][_eProlongationCoefIter] := GVL_ValidationCompletionMessage.gasSingleField[E_SettingsManagerStates.Idle];
		END_IF

	END_FOR
END_FOR

FOR _ePedCrossingIter := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO
	IF 	   _stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenBlinking <> _stPrivateEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenBlinking
		OR _stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenSolid  <> _stPrivateEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenSolid THEN	
				_stChangesDetection.stChangeDetectionStates.axPedPhaseTimings[_ePedCrossingIter] := TRUE;
				_stChangesDetection.stWidgetBackgroundColors.adwPedPhaseTimings[_ePedCrossingIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.InactivityAfterChange];
	ELSIF   _stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenBlinking = _stPrivateEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenBlinking
		AND _stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenSolid  = _stPrivateEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenSolid
		AND _stChangesDetection.stChangeDetectionStates.axPedPhaseTimings[_ePedCrossingIter] THEN
				_stChangesDetection.stChangeDetectionStates.axPedPhaseTimings[_ePedCrossingIter] := FALSE;
				_stValidation.stValidationMessages.asPedPhaseTimings[_ePedCrossingIter] := GVL_ValidationCompletionMessage.gasSingleField[E_SettingsManagerStates.Idle];
	END_IF
END_FOR

FOR _eTrLaneIter := E_TrafficLane.Nr1 TO E_TrafficLane.Nr10 DO
	IF  _stVisuHMIEditBuffer.stAdaptiveLogic.alrNormativeTrLaneWeights[_eTrLaneIter] <> _stPrivateEditBuffer.stAdaptiveLogic.alrNormativeTrLaneWeights[_eTrLaneIter] THEN
			_stChangesDetection.stChangeDetectionStates.axNormativeTrLaneWeights[_eTrLaneIter] := TRUE;
			_stChangesDetection.stWidgetBackgroundColors.adwNormativeTrLaneWeights[_eTrLaneIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.InactivityAfterChange];
	ELSIF	 _stVisuHMIEditBuffer.stAdaptiveLogic.alrNormativeTrLaneWeights[_eTrLaneIter] = _stPrivateEditBuffer.stAdaptiveLogic.alrNormativeTrLaneWeights[_eTrLaneIter]
		 AND _stChangesDetection.stChangeDetectionStates.axNormativeTrLaneWeights[_eTrLaneIter] THEN
		 _stChangesDetection.stChangeDetectionStates.axNormativeTrLaneWeights[_eTrLaneIter] := FALSE;
		_stValidation.stValidationMessages.asNormativeTrLaneWeights[_eTrLaneIter] := GVL_ValidationCompletionMessage.gasSingleField[E_SettingsManagerStates.Idle];
	END_IF
END_FOR

FOR _eProlongationThresholdsIter := E_StaticTrPhaseLoadThreshold.Basic TO E_StaticTrPhaseLoadThreshold.Maximum DO
	IF  _stVisuHMIEditBuffer.stAdaptiveLogic.arLoadThresholdCoeffsOfStaticTrPhases[_eProlongationThresholdsIter] <> _stPrivateEditBuffer.stAdaptiveLogic.arLoadThresholdCoeffsOfStaticTrPhases[_eProlongationThresholdsIter] THEN
		_stChangesDetection.stChangeDetectionStates.axTrPhaseExtensionThresholdCoeffs[_eProlongationThresholdsIter] := TRUE;
		_stChangesDetection.stWidgetBackgroundColors.adwTrPhaseExtensionThresholdCoeffs[_eProlongationThresholdsIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.InactivityAfterChange];
	ELSIF   _stVisuHMIEditBuffer.stAdaptiveLogic.arLoadThresholdCoeffsOfStaticTrPhases[_eProlongationThresholdsIter] = _stPrivateEditBuffer.stAdaptiveLogic.arLoadThresholdCoeffsOfStaticTrPhases[_eProlongationThresholdsIter]
		AND	_stChangesDetection.stChangeDetectionStates.axTrPhaseExtensionThresholdCoeffs[_eProlongationThresholdsIter] THEN
				_stChangesDetection.stChangeDetectionStates.axTrPhaseExtensionThresholdCoeffs[_eProlongationThresholdsIter] := FALSE;
				_stValidation.stValidationMessages.asTrPhaseExtensionThresholdCoeffs[_eProlongationThresholdsIter] := GVL_ValidationCompletionMessage.gasSingleField[E_SettingsManagerStates.Idle];
	END_IF
END_FOR

FOR _eRefObjectIter := E_ReferenceObject.Nr1 TO E_ReferenceObject.Nr8 DO
	IF _stVisuHMIEditBuffer.stAdaptiveLogic.alrRefObjectReferenceWeights[_eRefObjectIter] <> _stPrivateEditBuffer.stAdaptiveLogic.alrRefObjectReferenceWeights[_eRefObjectIter] THEN
		_stChangesDetection.stChangeDetectionStates.axRefObjectReferenceWeights[_eRefObjectIter] := TRUE;
		_stChangesDetection.stWidgetBackgroundColors.adwRefObjectReferenceWeights[_eRefObjectIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.InactivityAfterChange];
	ELSIF   _stVisuHMIEditBuffer.stAdaptiveLogic.alrRefObjectReferenceWeights[_eRefObjectIter] = _stPrivateEditBuffer.stAdaptiveLogic.alrRefObjectReferenceWeights[_eRefObjectIter]
		AND _stChangesDetection.stChangeDetectionStates.axRefObjectReferenceWeights[_eRefObjectIter] THEN
				_stChangesDetection.stChangeDetectionStates.axRefObjectReferenceWeights[_eRefObjectIter] := FALSE;
				_stValidation.stValidationMessages.asRefObjectReferenceWeights[_eRefObjectIter] := GVL_ValidationCompletionMessage.gasSingleField[E_SettingsManagerStates.Idle];
	END_IF	
END_FOR

IF _stVisuHMIEditBuffer.stAdaptiveLogic.tMinTrPhaseGreenTime <> _stPrivateEditBuffer.stAdaptiveLogic.tMinTrPhaseGreenTime THEN
		_stChangesDetection.stChangeDetectionStates.xMinTrPhaseGreenTime := TRUE;
		_stChangesDetection.stWidgetBackgroundColors.dwMinTrPhaseGreenTime := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.InactivityAfterChange];
ELSIF _stVisuHMIEditBuffer.stAdaptiveLogic.tMinTrPhaseGreenTime = _stPrivateEditBuffer.stAdaptiveLogic.tMinTrPhaseGreenTime
	 AND _stChangesDetection.stChangeDetectionStates.xMinTrPhaseGreenTime THEN
		_stChangesDetection.stChangeDetectionStates.xMinTrPhaseGreenTime := FALSE;
		_stValidation.stValidationMessages.sMinTrPhaseGreenTime := GVL_ValidationCompletionMessage.gasSingleField[E_SettingsManagerStates.Idle];
END_IF

IF _stVisuHMIEditBuffer.stAdaptiveLogic.tTrPhaseFlowGapTime <> _stPrivateEditBuffer.stAdaptiveLogic.tTrPhaseFlowGapTime THEN
	_stChangesDetection.stChangeDetectionStates.xTrPhaseFlowGapTime := TRUE;
	_stChangesDetection.stWidgetBackgroundColors.dwTrPhaseFlowGapTime := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.InactivityAfterChange];
ELSIF 	 _stVisuHMIEditBuffer.stAdaptiveLogic.tTrPhaseFlowGapTime = _stPrivateEditBuffer.stAdaptiveLogic.tTrPhaseFlowGapTime
	 AND _stChangesDetection.stChangeDetectionStates.xTrPhaseFlowGapTime THEN
			_stChangesDetection.stChangeDetectionStates.xTrPhaseFlowGapTime := FALSE;
			_stValidation.stValidationMessages.sTrPhaseFlowGapTime := GVL_ValidationCompletionMessage.gasSingleField[E_SettingsManagerStates.Idle];
END_IF

IF _stVisuHMIEditBuffer.tWaitTimeAfterFault <> _stPrivateEditBuffer.tWaitTimeAfterFault THEN
	_stChangesDetection.stChangeDetectionStates.xWaitTimeAfterFault := TRUE;
	_stChangesDetection.stWidgetBackgroundColors.adwWaitTimeAfterFault := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.InactivityAfterChange];
ELSIF	_stVisuHMIEditBuffer.tWaitTimeAfterFault = _stPrivateEditBuffer.tWaitTimeAfterFault
	AND _stChangesDetection.stChangeDetectionStates.xWaitTimeAfterFault THEN
	_stChangesDetection.stChangeDetectionStates.xWaitTimeAfterFault := FALSE;
	_stValidation.stValidationMessages.sWaitTimeAfterFault := GVL_ValidationCompletionMessage.gasSingleField[E_SettingsManagerStates.Idle];
END_IF

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M21_Validate *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/2_SettingsManager/FB_0002_SettingsManager/FB_SettingsManager *)
(* ------------------------------------------------------------ *)
METHOD PUBLIC M21_Validate
VAR
	mxTrPhaseHasSufficientTimeForPeds : BOOL;
	mxPedPhaseDoesNotExceedTrPhase    : BOOL;
	mePermittingTrPhase               : E_StaticTrafficPhase;
	mePedIterator                     : E_PedestrianCrossing;
END_VAR

(* --- Implementation M21_Validate --- *)
															// Green timings of Static Traffic phases
FOR _eStatTrPhaseIter := E_StaticTrafficPhase.F1 TO E_StaticTrafficPhase.F4 DO
	IF _stVisuHMIEditBuffer.stStaticTrPhases.astTimings[_eStatTrPhaseIter].tGreen = _stPrivateEditBuffer.stStaticTrPhases.astTimings[_eStatTrPhaseIter].tGreen THEN
		_stValidation.stValidationStates.aeStaticTrPhaseGreenTimings[_eStatTrPhaseIter] := E_ValidationStates.Neutral;
		_stValidation.stValidationMessages.asStaticTrPhaseGreenTimings[_eStatTrPhaseIter] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral];
	ELSE
		mxTrPhaseHasSufficientTimeForPeds := TRUE;
		FOR mePedIterator := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO
			IF GVL_PedPhasesStartWindows.gastPedPhaseToStaticTrPhaseBinding[mePedIterator].ePermittingTrPhase = _eStatTrPhaseIter THEN
				IF _stVisuHMIEditBuffer.stStaticTrPhases.astTimings[_eStatTrPhaseIter].tGreen < 
				   		(_stVisuHMIEditBuffer.stPedPhases.astPedTimings[mePedIterator].tGreenBlinking + _stVisuHMIEditBuffer.stPedPhases.astPedTimings[mePedIterator].tGreenSolid) THEN
					mxTrPhaseHasSufficientTimeForPeds := FALSE;
				END_IF
			END_IF
		END_FOR

		IF (_stVisuHMIEditBuffer.stStaticTrPhases.astTimings[_eStatTrPhaseIter].tGreen >= T#10S)
			AND (_stVisuHMIEditBuffer.stStaticTrPhases.astTimings[_eStatTrPhaseIter].tGreen <= T#60S)
			AND ((TIME_TO_DINT(_stVisuHMIEditBuffer.stStaticTrPhases.astTimings[_eStatTrPhaseIter].tGreen) MOD 5000) = 0) 
			AND mxTrPhaseHasSufficientTimeForPeds THEN
				_stValidation.stValidationStates.aeStaticTrPhaseGreenTimings[_eStatTrPhaseIter] := E_ValidationStates.Successful;
				_stValidation.stValidationMessages.asStaticTrPhaseGreenTimings[_eStatTrPhaseIter] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Successful];
				_stChangesDetection.stWidgetBackgroundColors.adwStaticTrPhaseGreenTimings[_eStatTrPhaseIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.SuccessfulValidation];
		ELSE
				_stValidation.stValidationStates.aeStaticTrPhaseGreenTimings[_eStatTrPhaseIter] := E_ValidationStates.Error;
				_stValidation.stValidationMessages.asStaticTrPhaseGreenTimings[_eStatTrPhaseIter] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Error];
				_stChangesDetection.stWidgetBackgroundColors.adwStaticTrPhaseGreenTimings[_eStatTrPhaseIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.ValidationError];
		END_IF
	END_IF
END_FOR


															// Green prolongation coefficients of Static Traffic phases
FOR _eStatTrPhaseIter := E_StaticTrafficPhase.F1 TO E_StaticTrafficPhase.F4 DO
	FOR _eProlongationCoefIter := E_StaticTrPhaseGreenExtensionCoefficient.Standard TO E_StaticTrPhaseGreenExtensionCoefficient.Maximum DO
		IF 		_stVisuHMIEditBuffer.stStaticTrPhases.astGreenExtensionCoeff[_eStatTrPhaseIter][_eProlongationCoefIter].iFractionNumerator = _stPrivateEditBuffer.stStaticTrPhases.astGreenExtensionCoeff[_eStatTrPhaseIter][_eProlongationCoefIter].iFractionNumerator
			AND _stVisuHMIEditBuffer.stStaticTrPhases.astGreenExtensionCoeff[_eStatTrPhaseIter][_eProlongationCoefIter].iFractionDenominator	 = _stPrivateEditBuffer.stStaticTrPhases.astGreenExtensionCoeff[_eStatTrPhaseIter][_eProlongationCoefIter].iFractionDenominator THEN
					_stValidation.stValidationStates.aaeStaticTrPhaseGreenTimingsExtensionCoeffs[_eStatTrPhaseIter][_eProlongationCoefIter] := E_ValidationStates.Neutral;
					_stValidation.stValidationMessages.aasStaticTrPhaseGreenTimingsExtensionCoeffs[_eStatTrPhaseIter][_eProlongationCoefIter] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral];
		ELSE
			IF _stVisuHMIEditBuffer.stStaticTrPhases.astGreenExtensionCoeff[_eStatTrPhaseIter][_eProlongationCoefIter].iFractionDenominator <> 0
				AND ((TIME_TO_DINT(_stVisuHMIEditBuffer.stStaticTrPhases.astTimings[_eStatTrPhaseIter].tGreen))/1000
				MOD _stVisuHMIEditBuffer.stStaticTrPhases.astGreenExtensionCoeff[_eStatTrPhaseIter][_eProlongationCoefIter].iFractionDenominator) = 0 THEN
					_stValidation.stValidationStates.aaeStaticTrPhaseGreenTimingsExtensionCoeffs[_eStatTrPhaseIter][_eProlongationCoefIter] := E_ValidationStates.Successful;
					_stValidation.stValidationMessages.aasStaticTrPhaseGreenTimingsExtensionCoeffs[_eStatTrPhaseIter][_eProlongationCoefIter] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Successful];
					_stChangesDetection.stWidgetBackgroundColors.aadwStaticTrPhaseGreenTimingsExtensionCoeffs[_eStatTrPhaseIter][_eProlongationCoefIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.SuccessfulValidation];
			ELSE
					_stValidation.stValidationStates.aaeStaticTrPhaseGreenTimingsExtensionCoeffs[_eStatTrPhaseIter][_eProlongationCoefIter] := E_ValidationStates.Error;
					_stValidation.stValidationMessages.aasStaticTrPhaseGreenTimingsExtensionCoeffs[_eStatTrPhaseIter][_eProlongationCoefIter] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Error];
					_stChangesDetection.stWidgetBackgroundColors.aadwStaticTrPhaseGreenTimingsExtensionCoeffs[_eStatTrPhaseIter][_eProlongationCoefIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.ValidationError];
			END_IF
		END_IF
	END_FOR
END_FOR


															// Timings of Pedestrian phases
FOR _ePedCrossingIter := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO
	IF 		(_stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenBlinking = _stPrivateEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenBlinking)
		AND (_stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenSolid  = _stPrivateEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenSolid) THEN	
			_stValidation.stValidationStates.aePedPhaseTimings[_ePedCrossingIter] := E_ValidationStates.Neutral;
			_stValidation.stValidationMessages.asPedPhaseTimings[_ePedCrossingIter] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral];	
	ELSE
		mxPedPhaseDoesNotExceedTrPhase := TRUE;
		mePermittingTrPhase := GVL_PedPhasesStartWindows.gastPedPhaseToStaticTrPhaseBinding[_ePedCrossingIter].ePermittingTrPhase;
		
		IF mePermittingTrPhase >= E_StaticTrafficPhase.F1 AND mePermittingTrPhase <= E_StaticTrafficPhase.F4 THEN
			IF (_stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenBlinking + _stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenSolid) >
					_stVisuHMIEditBuffer.stStaticTrPhases.astTimings[mePermittingTrPhase].tGreen THEN
				mxPedPhaseDoesNotExceedTrPhase := FALSE;
			END_IF
		END_IF

		IF 		 _stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenBlinking >= T#2S
			AND  _stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenBlinking <= T#5S
			AND (_stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenBlinking + _stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenSolid) >= T#10S
			AND (_stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenBlinking + _stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenSolid) <= T#40S
			AND (TIME_TO_DINT(_stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenBlinking + _stVisuHMIEditBuffer.stPedPhases.astPedTimings[_ePedCrossingIter].tGreenSolid)) MOD 5000 = 0 
			AND mxPedPhaseDoesNotExceedTrPhase THEN
			_stValidation.stValidationStates.aePedPhaseTimings[_ePedCrossingIter] := E_ValidationStates.Successful;
			_stValidation.stValidationMessages.asPedPhaseTimings[_ePedCrossingIter] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Successful];
			_stChangesDetection.stWidgetBackgroundColors.adwPedPhaseTimings[_ePedCrossingIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.SuccessfulValidation];
		ELSE		
			_stValidation.stValidationStates.aePedPhaseTimings[_ePedCrossingIter] := E_ValidationStates.Error;
			_stValidation.stValidationMessages.asPedPhaseTimings[_ePedCrossingIter] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Error];
			_stChangesDetection.stWidgetBackgroundColors.adwPedPhaseTimings[_ePedCrossingIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.ValidationError];
		END_IF		
	END_IF
END_FOR


															// Normative weights of Traffic Lanes
FOR _eTrLaneIter := E_TrafficLane.Nr1 TO E_TrafficLane.Nr10 DO
	IF  _stVisuHMIEditBuffer.stAdaptiveLogic.alrNormativeTrLaneWeights[_eTrLaneIter] = _stPrivateEditBuffer.stAdaptiveLogic.alrNormativeTrLaneWeights[_eTrLaneIter] THEN
		_stValidation.stValidationStates.aeNormativeTrLaneWeights[_eTrLaneIter] := E_ValidationStates.Neutral;
		_stValidation.stValidationMessages.asNormativeTrLaneWeights[_eTrLaneIter] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral];
	ELSE
		IF _stVisuHMIEditBuffer.stAdaptiveLogic.alrNormativeTrLaneWeights[_eTrLaneIter] >= 5.0
			AND _stVisuHMIEditBuffer.stAdaptiveLogic.alrNormativeTrLaneWeights[_eTrLaneIter] <= 20.0
			AND F_LrealModIsZero(_stVisuHMIEditBuffer.stAdaptiveLogic.alrNormativeTrLaneWeights[_eTrLaneIter], GVL_CONST.crMinTrUnitWeight)THEN
					_stValidation.stValidationStates.aeNormativeTrLaneWeights[_eTrLaneIter] := E_ValidationStates.Successful;
					_stValidation.stValidationMessages.asNormativeTrLaneWeights[_eTrLaneIter] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Successful];
					_stChangesDetection.stWidgetBackgroundColors.adwNormativeTrLaneWeights[_eTrLaneIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.SuccessfulValidation];
		ELSE
			_stValidation.stValidationStates.aeNormativeTrLaneWeights[_eTrLaneIter] := E_ValidationStates.Error;
			_stValidation.stValidationMessages.asNormativeTrLaneWeights[_eTrLaneIter] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Error];
			_stChangesDetection.stWidgetBackgroundColors.adwNormativeTrLaneWeights[_eTrLaneIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.ValidationError];
		END_IF
	END_IF
END_FOR


															// Base load threshold coefficient of Static Traffic phases
IF _stVisuHMIEditBuffer.stAdaptiveLogic.arLoadThresholdCoeffsOfStaticTrPhases[E_StaticTrPhaseLoadThreshold.Basic] = _stPrivateEditBuffer.stAdaptiveLogic.arLoadThresholdCoeffsOfStaticTrPhases[E_StaticTrPhaseLoadThreshold.Basic] THEN
		_stValidation.stValidationStates.aeTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Basic] := E_ValidationStates.Neutral;
		_stValidation.stValidationMessages.asTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Basic] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral];
	ELSE	
		IF _stVisuHMIEditBuffer.stAdaptiveLogic.arLoadThresholdCoeffsOfStaticTrPhases[E_StaticTrPhaseLoadThreshold.Basic] >= 1.1
			AND _stVisuHMIEditBuffer.stAdaptiveLogic.arLoadThresholdCoeffsOfStaticTrPhases[E_StaticTrPhaseLoadThreshold.Basic] <= 1.5 THEN
				_stValidation.stValidationStates.aeTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Basic] := E_ValidationStates.Successful;
				_stValidation.stValidationMessages.asTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Basic] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Successful];
				_stChangesDetection.stWidgetBackgroundColors.adwTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Basic] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.SuccessfulValidation];
		ELSE
			_stValidation.stValidationStates.aeTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Basic] := E_ValidationStates.Error;
			_stValidation.stValidationMessages.asTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Basic] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Error];
			_stChangesDetection.stWidgetBackgroundColors.adwTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Basic] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.ValidationError];
		END_IF
END_IF
		
		
															// Maximum load threshold coefficient of Static Traffic phases
IF _stVisuHMIEditBuffer.stAdaptiveLogic.arLoadThresholdCoeffsOfStaticTrPhases[E_StaticTrPhaseLoadThreshold.Maximum] = _stPrivateEditBuffer.stAdaptiveLogic.arLoadThresholdCoeffsOfStaticTrPhases[E_StaticTrPhaseLoadThreshold.Maximum] THEN
		_stValidation.stValidationStates.aeTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Maximum] := E_ValidationStates.Neutral;
		_stValidation.stValidationMessages.asTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Maximum] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral];
	ELSE
		IF _stVisuHMIEditBuffer.stAdaptiveLogic.arLoadThresholdCoeffsOfStaticTrPhases[E_StaticTrPhaseLoadThreshold.Maximum] >= 1.5
			AND _stVisuHMIEditBuffer.stAdaptiveLogic.arLoadThresholdCoeffsOfStaticTrPhases[E_StaticTrPhaseLoadThreshold.Maximum] <= 2.5 THEN
				_stValidation.stValidationStates.aeTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Maximum] := E_ValidationStates.Successful;
				_stValidation.stValidationMessages.asTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Maximum] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Successful];
				_stChangesDetection.stWidgetBackgroundColors.adwTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Maximum] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.SuccessfulValidation];	
		ELSE
			_stValidation.stValidationStates.aeTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Maximum] := E_ValidationStates.Error;
			_stValidation.stValidationMessages.asTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Maximum] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Error];		
			_stChangesDetection.stWidgetBackgroundColors.adwTrPhaseExtensionThresholdCoeffs[E_StaticTrPhaseLoadThreshold.Maximum] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.ValidationError];	
		END_IF	
END_IF


															// Reference weights of Reference Objects
FOR _eRefObjectIter := E_ReferenceObject.Nr1 TO E_ReferenceObject.Nr8 DO
	IF _stVisuHMIEditBuffer.stAdaptiveLogic.alrRefObjectReferenceWeights[_eRefObjectIter] = _stPrivateEditBuffer.stAdaptiveLogic.alrRefObjectReferenceWeights[_eRefObjectIter] THEN
		_stValidation.stValidationStates.aeReferenceObjectReferenceWeights[_eRefObjectIter] := E_ValidationStates.Neutral;
		_stValidation.stValidationMessages.asRefObjectReferenceWeights[_eRefObjectIter] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral];
	ELSE		
		IF _stVisuHMIEditBuffer.stAdaptiveLogic.alrRefObjectReferenceWeights[_eRefObjectIter] >= 1.0
			AND _stVisuHMIEditBuffer.stAdaptiveLogic.alrRefObjectReferenceWeights[_eRefObjectIter] <= 5.0
			AND F_LrealModIsZero(_stVisuHMIEditBuffer.stAdaptiveLogic.alrRefObjectReferenceWeights[_eRefObjectIter], GVL_CONST.crMinTrUnitWeight) THEN
					_stValidation.stValidationStates.aeReferenceObjectReferenceWeights[_eRefObjectIter] := E_ValidationStates.Successful;
					_stValidation.stValidationMessages.asRefObjectReferenceWeights[_eRefObjectIter] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Successful];
					_stChangesDetection.stWidgetBackgroundColors.adwRefObjectReferenceWeights[_eRefObjectIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.SuccessfulValidation];	
		ELSE
			_stValidation.stValidationStates.aeReferenceObjectReferenceWeights[_eRefObjectIter] := E_ValidationStates.Error;
			_stValidation.stValidationMessages.asRefObjectReferenceWeights[_eRefObjectIter] := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Error];
			_stChangesDetection.stWidgetBackgroundColors.adwRefObjectReferenceWeights[_eRefObjectIter] := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.ValidationError];
		END_IF
	END_IF	
END_FOR


															// Minimum green time of Traffic phase
IF _stVisuHMIEditBuffer.stAdaptiveLogic.tMinTrPhaseGreenTime = _stPrivateEditBuffer.stAdaptiveLogic.tMinTrPhaseGreenTime THEN
	_stValidation.stValidationStates.eMinTrPhaseGreenTime := E_ValidationStates.Neutral;
	_stValidation.stValidationMessages.sMinTrPhaseGreenTime := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral];	
ELSE
	IF		_stVisuHMIEditBuffer.stAdaptiveLogic.tMinTrPhaseGreenTime >= T#10S
		AND _stVisuHMIEditBuffer.stAdaptiveLogic.tMinTrPhaseGreenTime < _stVisuHMIEditBuffer.stStaticTrPhases.astTimings[E_StaticTrafficPhase.F1].tGreen
		AND _stVisuHMIEditBuffer.stAdaptiveLogic.tMinTrPhaseGreenTime < _stVisuHMIEditBuffer.stStaticTrPhases.astTimings[E_StaticTrafficPhase.F2].tGreen
		AND _stVisuHMIEditBuffer.stAdaptiveLogic.tMinTrPhaseGreenTime < _stVisuHMIEditBuffer.stStaticTrPhases.astTimings[E_StaticTrafficPhase.F3].tGreen
		AND _stVisuHMIEditBuffer.stAdaptiveLogic.tMinTrPhaseGreenTime < _stVisuHMIEditBuffer.stStaticTrPhases.astTimings[E_StaticTrafficPhase.F4].tGreen THEN
			_stValidation.stValidationStates.eMinTrPhaseGreenTime				:= E_ValidationStates.Successful;
			_stValidation.stValidationMessages.sMinTrPhaseGreenTime 		:= GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Successful];
			_stChangesDetection.stWidgetBackgroundColors.dwMinTrPhaseGreenTime := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.SuccessfulValidation];
	ELSE
		_stValidation.stValidationStates.eMinTrPhaseGreenTime := E_ValidationStates.Error;
		_stValidation.stValidationMessages.sMinTrPhaseGreenTime := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Error];
		_stChangesDetection.stWidgetBackgroundColors.dwMinTrPhaseGreenTime := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.ValidationError];
	END_IF
END_IF


															// Flow gap time of Traffic phase
IF _stVisuHMIEditBuffer.stAdaptiveLogic.tTrPhaseFlowGapTime = _stPrivateEditBuffer.stAdaptiveLogic.tTrPhaseFlowGapTime THEN
	_stValidation.stValidationStates.eTrPhaseFlowGapTime := E_ValidationStates.Neutral;
	_stValidation.stValidationMessages.sTrPhaseFlowGapTime := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral];
ELSE
	IF _stVisuHMIEditBuffer.stAdaptiveLogic.tTrPhaseFlowGapTime >= T#3S
		AND _stVisuHMIEditBuffer.stAdaptiveLogic.tTrPhaseFlowGapTime <= T#10S THEN
			_stValidation.stValidationStates.eTrPhaseFlowGapTime := E_ValidationStates.Successful;
			_stValidation.stValidationMessages.sTrPhaseFlowGapTime := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Successful];
			_stChangesDetection.stWidgetBackgroundColors.dwTrPhaseFlowGapTime := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.SuccessfulValidation];
	ELSE
		_stValidation.stValidationStates.eTrPhaseFlowGapTime := E_ValidationStates.Error;
		_stValidation.stValidationMessages.sTrPhaseFlowGapTime := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Error];
		_stChangesDetection.stWidgetBackgroundColors.dwTrPhaseFlowGapTime := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.ValidationError];
	END_IF
END_IF


															// Wait time after fault
IF _stVisuHMIEditBuffer.tWaitTimeAfterFault = _stPrivateEditBuffer.tWaitTimeAfterFault THEN
	_stValidation.stValidationStates.eWaitTimeAfterFault := E_ValidationStates.Neutral;
	_stValidation.stValidationMessages.sWaitTimeAfterFault := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral];
ELSE
	IF _stVisuHMIEditBuffer.tWaitTimeAfterFault >= T#3S
		AND _stVisuHMIEditBuffer.tWaitTimeAfterFault <= T#10S THEN
		_stValidation.stValidationStates.eWaitTimeAfterFault := E_ValidationStates.Successful;
		_stValidation.stValidationMessages.sWaitTimeAfterFault := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Successful];
		_stChangesDetection.stWidgetBackgroundColors.adwWaitTimeAfterFault := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.SuccessfulValidation];
	ELSE
		_stValidation.stValidationStates.eWaitTimeAfterFault := E_ValidationStates.Error;
		_stValidation.stValidationMessages.sWaitTimeAfterFault := GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Error];
		_stChangesDetection.stWidgetBackgroundColors.adwWaitTimeAfterFault := GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.ValidationError];
	END_IF	
END_IF

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M22_SaveValidConfig *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/2_SettingsManager/FB_0002_SettingsManager/FB_SettingsManager *)
(* ------------------------------------------------------------ *)
METHOD M22_SaveValidConfig : BOOL

(* --- Implementation M22_SaveValidConfig --- *)
IF M30_HasError() THEN
	_sGeneralValidationMessage := GVL_ValidationCompletionMessage.gasGeneral[E_ValidationStates.Error];
	M22_SaveValidConfig := FALSE;
ELSE
																				// --- Synchronize Operational Settings ---
																				// Before overwriting the entire active configuration with the HMI buffer, 
																				// we must pull the latest Operational Settings (which could have been changed directly) 
																				// into the buffer so they are not overwritten with stale data.
	_stVisuHMIEditBuffer.stPedPhases.astAutoRequestBySchedule			:= GVL_SystemConfiguration.gstConfiguration.stPedPhases.astAutoRequestBySchedule;
	_stVisuHMIEditBuffer.stPedPhases.axDispatcherManualAutoRequestOn	:= GVL_SystemConfiguration.gstConfiguration.stPedPhases.axDispatcherManualAutoRequestOn;
		
																				// Apply all changes to the active configuration
	GVL_SystemConfiguration.gstConfiguration := _stVisuHMIEditBuffer;
	GVL_SystemConfiguration.guiTrafficStructureChangesCounter := GVL_SystemConfiguration.guiTrafficStructureChangesCounter + 1;	
	_stPrivateEditBuffer := GVL_SystemConfiguration.gstConfiguration;	
	_sGeneralValidationMessage := GVL_ValidationCompletionMessage.gasGeneral[E_ValidationStates.Successful];
	M22_SaveValidConfig := TRUE;
END_IF

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M30_HasError *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/2_SettingsManager/FB_0002_SettingsManager/FB_SettingsManager *)
(* ------------------------------------------------------------ *)
METHOD M30_HasError : BOOL

(* --- Implementation M30_HasError --- *)
M30_HasError := FALSE;

FOR _eStatTrPhaseIter := E_StaticTrafficPhase.F1 TO E_StaticTrafficPhase.F4 DO
	IF _stValidation.stValidationStates.aeStaticTrPhaseGreenTimings[_eStatTrPhaseIter] = E_ValidationStates.Error THEN
		M30_HasError := TRUE;
		RETURN;
	END_IF	
END_FOR

FOR _eStatTrPhaseIter := E_StaticTrafficPhase.F1 TO E_StaticTrafficPhase.F4 DO
	FOR _eProlongationCoefIter := E_StaticTrPhaseGreenExtensionCoefficient.Standard TO E_StaticTrPhaseGreenExtensionCoefficient.Maximum DO
		IF _stValidation.stValidationStates.aaeStaticTrPhaseGreenTimingsExtensionCoeffs[_eStatTrPhaseIter][_eProlongationCoefIter] = E_ValidationStates.Error THEN 
			M30_HasError := TRUE;
			RETURN;
		END_IF
	END_FOR
END_FOR

FOR _ePedCrossingIter := E_PedestrianCrossing.Nr1 TO E_PedestrianCrossing.Nr4 DO
	IF _stValidation.stValidationStates.aePedPhaseTimings[_ePedCrossingIter] = E_ValidationStates.Error THEN	
		M30_HasError := TRUE;
		RETURN;
	END_IF
END_FOR

FOR _eTrLaneIter := E_TrafficLane.Nr1 TO E_TrafficLane.Nr10 DO
	IF _stValidation.stValidationStates.aeNormativeTrLaneWeights[_eTrLaneIter] = E_ValidationStates.Error THEN
		M30_HasError := TRUE;
		RETURN;
	END_IF
END_FOR

FOR _eProlongationThresholdsIter := E_StaticTrPhaseLoadThreshold.Basic TO E_StaticTrPhaseLoadThreshold.Maximum DO
	IF  _stValidation.stValidationStates.aeTrPhaseExtensionThresholdCoeffs[_eProlongationThresholdsIter] = E_ValidationStates.Error THEN
		M30_HasError := TRUE;
		RETURN;
	END_IF	
END_FOR

FOR _eRefObjectIter := E_ReferenceObject.Nr1 TO E_ReferenceObject.Nr8 DO
	IF _stValidation.stValidationStates.aeReferenceObjectReferenceWeights[_eRefObjectIter] = E_ValidationStates.Error THEN
		M30_HasError := TRUE;			
		RETURN;
	END_IF
END_FOR
	
IF 	_stValidation.stValidationStates.eMinTrPhaseGreenTime = E_ValidationStates.Error OR 
	_stValidation.stValidationStates.eTrPhaseFlowGapTime = E_ValidationStates.Error OR
	_stValidation.stValidationStates.eWaitTimeAfterFault = E_ValidationStates.Error THEN
		M30_HasError := TRUE;
END_IF

(* ------------------------------------------------------------ *)
(* METHOD/PROPERTY/ACTION: M40_ClearValidationMessages *)
(* Device/PLC Logic/Application/03_POUs/1_FB_in_PRG_MAIN/2_SettingsManager/FB_0002_SettingsManager/FB_SettingsManager *)
(* ------------------------------------------------------------ *)
METHOD M40_ClearValidationMessages

(* --- Implementation M40_ClearValidationMessages --- *)
	_stValidation := GVL_Templates.gstCleanValidationTemplate;
	_sGeneralValidationMessage := GVL_ValidationCompletionMessage.gasGeneral[E_ValidationStates.Neutral];
	_stChangesDetection := GVL_Templates.gstCleanDetectionTemplate;