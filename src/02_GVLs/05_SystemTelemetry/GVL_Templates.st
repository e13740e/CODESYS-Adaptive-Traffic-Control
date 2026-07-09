
(* ============================================================ *)
(* POU/FB/DUT/GVL: GVL_Templates *)
(* Device/PLC Logic/Application/02_GVLs/05_SystemTelemetry *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: GVL_Templates
	
	PURPOSE:
	Global configuration list providing pristine, default states for telemetry 
	structures.
	
	Contains "clean" templates for Validation (`gstCleanValidationTemplate`) 
	and Change Detection (`gstCleanDetectionTemplate`) objects. These are 
	used to quickly reset the telemetry state machine (e.g., clearing all 
	errors and unsaved change flags when a reset or successful save occurs).
==================================================================== *)
{attribute 'qualified_only'}
VAR_GLOBAL
	gstCleanValidationTemplate : ST_Validation :=(
		stValidationStates := (
			aeStaticTrPhaseGreenTimings :=
			[	E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral],
			aaeStaticTrPhaseGreenTimingsExtensionCoeffs :=
			[	[	E_ValidationStates.Neutral, 
                	E_ValidationStates.Neutral, 
                	E_ValidationStates.Neutral],
				[	E_ValidationStates.Neutral, 
                	E_ValidationStates.Neutral, 
                	E_ValidationStates.Neutral],
				[	E_ValidationStates.Neutral, 
                	E_ValidationStates.Neutral, 
                	E_ValidationStates.Neutral],
				[	E_ValidationStates.Neutral, 
                	E_ValidationStates.Neutral, 
                	E_ValidationStates.Neutral]],			
			aePedPhaseTimings :=
			[	E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral],
			aeNormativeTrLaneWeights :=
			[	E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral,
				E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral,
				E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral,
				E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral],
			aeTrPhaseExtensionThresholdCoeffs :=
			[	E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral],
			aeReferenceObjectReferenceWeights :=
			[	E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral,
				E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral,
				E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral,
				E_ValidationStates.Neutral, 
                E_ValidationStates.Neutral],
			eMinTrPhaseGreenTime			:= E_ValidationStates.Neutral,
			eTrPhaseFlowGapTime		:= E_ValidationStates.Neutral,
			eWaitTimeAfterFault	:= E_ValidationStates.Neutral	
		),
		
		stValidationMessages	:=(
			asStaticTrPhaseGreenTimings :=
			[	GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral]],
				
			aasStaticTrPhaseGreenTimingsExtensionCoeffs :=
			[	[	GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
					GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
					GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral]],
			
				[	GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
					GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
					GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral]],
				
				[	GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
					GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
					GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral]],
			
				[	GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
					GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
					GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral]]],
					
			asPedPhaseTimings :=
			[	GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral]],
				
			asNormativeTrLaneWeights :=
			[	GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral]],
				
			asTrPhaseExtensionThresholdCoeffs :=
			[	GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral]],
				
			asRefObjectReferenceWeights :=
			[	GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
				GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral]],
				
			sMinTrPhaseGreenTime			:= GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
			sTrPhaseFlowGapTime		:= GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral],
			sWaitTimeAfterFault	:= GVL_ValidationCompletionMessage.gasSingleField[E_ValidationStates.Neutral]
		)
	);
	
	gstCleanDetectionTemplate : ST_ChangeDetection :=
	(
		stChangeDetectionStates	:= (
			axStaticTrPhaseGreenTimings					:= [FALSE, FALSE, FALSE, FALSE],
			aaxStaticTrPhaseGreenTimingsExtensionCoeffs	:= [[FALSE, FALSE, FALSE], [FALSE, FALSE, FALSE], [FALSE, FALSE, FALSE], [FALSE, FALSE, FALSE]],		
			axPedPhaseTimings							:= [FALSE, FALSE, FALSE, FALSE],
			axNormativeTrLaneWeights					:= [FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE],
			axTrPhaseExtensionThresholdCoeffs			:= [FALSE, FALSE],
			axRefObjectReferenceWeights					:= [FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE],
			xMinTrPhaseGreenTime						:= FALSE,
			xTrPhaseFlowGapTime							:= FALSE,
			xWaitTimeAfterFault							:= FALSE	
		),
		
		stWidgetBackgroundColors	:= (
			adwStaticTrPhaseGreenTimings :=
				[ 	GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity]],
			aadwStaticTrPhaseGreenTimingsExtensionCoeffs :=
				[	[	GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
						GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
						GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity]],
					[	GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
						GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
						GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity]],
					[	GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
						GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
						GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity]],
					[	GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
						GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
						GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity]]],
			adwPedPhaseTimings :=
				[	GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity]],
			adwNormativeTrLaneWeights :=
				[	GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity]],
			adwTrPhaseExtensionThresholdCoeffs :=
				[	GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity]],
			adwRefObjectReferenceWeights :=
				[	GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
					GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity]],
					
			dwMinTrPhaseGreenTime			:= GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
			dwTrPhaseFlowGapTime		:= GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity],
			adwWaitTimeAfterFault	:= GVL_ColorPalette.g_adwChangeStatePalette[E_WidgetBackgroundColor.WaitingWithoutActivity]
		)
	);
	
END_VAR