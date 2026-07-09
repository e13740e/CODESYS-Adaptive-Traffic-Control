
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_StaticTrPhaseGreenExtCoeffParams *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator/AdaptiveLogic *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_StaticTrPhaseGreenExtCoeffParams
	
	PURPOSE:
	Parameters for the static traffic phase green extension coefficient.
==================================================================== *)
TYPE ST_StaticTrPhaseGreenExtCoeffParams :
	STRUCT	
		iFractionNumerator		: INT;	// Fraction numerator
		iFractionDenominator	: INT;	// Fraction denominator
	END_STRUCT
END_TYPE