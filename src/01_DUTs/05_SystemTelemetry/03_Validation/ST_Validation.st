
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_Validation *)
(* Device/PLC Logic/Application/01_DUTs/05_SystemTelemetry/03_Validation *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_Validation
	
	PURPOSE:
	A top-level wrapper structure that combines both validation states and validation 
	messages into a single coherent object.
	
	This structure acts as the definitive source of truth for all validation feedback 
	in the system. It pairs the boolean/enum states (ST_ValidationStates) used for 
	logic and visual color-coding with the corresponding human-readable strings 
	(ST_ValidationMessages) used for textual feedback on the HMI.
==================================================================== *)
TYPE ST_Validation :
STRUCT
	stValidationStates		: ST_ValidationStates;
	stValidationMessages	: ST_ValidationMessages;
END_STRUCT
END_TYPE