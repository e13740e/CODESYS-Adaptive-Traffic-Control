
(* ============================================================ *)
(* POU/FB/DUT/GVL: E_StaticTrPhaseGreenExtensionCoefficient *)
(* Device/PLC Logic/Application/01_DUTs/03_Traffic_Orchestrator/AdaptiveLogic *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: E_StaticTrPhaseGreenExtensionCoefficient
	
	PURPOSE:
	Provides a set of named coefficients for dynamically changing the
	duration of the green signal. Used to implement the Phase Extension
	algorithm.
	
	APPLICATION:
	FB_AdaptiveLogic outputs a value of this type as a recommendation for
	the phase scheduler. The scheduler, in turn, uses this coefficient
	to calculate the final duration of the green signal for the next
	traffic phase.
==================================================================== *)

{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_StaticTrPhaseGreenExtensionCoefficient :
(
	Standard	:= 0, // Standard duration (x1)
	Extended	:= 1, // Extended duration (x4/3)
	Maximum		:= 2  // Maximum duration (x5/3)
);
END_TYPE