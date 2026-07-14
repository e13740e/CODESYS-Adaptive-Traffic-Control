
(* ============================================================ *)
(* POU/FB/DUT/GVL: F_LrealFloor *)
(* Device/PLC Logic/Application/03_POUs/0_FUNCTION *)
(* ============================================================ *)
(* Calculates the largest integer less than or equal to the given LREAL number. *)
(* F_LrealFloor(X) = floor(X) *)
FUNCTION F_LrealFloor : LINT
VAR_INPUT
	inlrX : LREAL; // The input number to be floored.
END_VAR

(*
	Calculation Strategy:
	Converts LREAL to LINT directly. Since type conversion truncates towards zero, 
	if the result is greater than the original (which happens for negative numbers 
	with fractions), it subtracts 1 to achieve the true mathematical floor.
*)

(* --- Implementation F_LrealFloor --- *)
F_LrealFloor := LREAL_TO_LINT(inlrX); // Truncate towards zero
IF LINT_TO_LREAL(F_LrealFloor) > inlrX THEN
	F_LrealFloor := F_LrealFloor - 1; // Adjust for negative fractional numbers
END_IF;

(*
	Technical Passport:
	Pure Math Function. Standardizes floor behavior across positive and negative reals.
*)