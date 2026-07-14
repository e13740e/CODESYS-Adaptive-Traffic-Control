
(* ============================================================ *)
(* POU/FB/DUT/GVL: _03_Settings_for_testing_the_adaptive_logic_of_the_intersections_operation *)
(* Device/PLC Logic/Application/06_Ddocumentation *)
(* ============================================================ *)
Settings FOR testing the adaptive logic OF the intersection’s operation

1. Configuring intersection AND simulator parameters FOR triggering the adaptive intersection logic, specifically the early termination OF the diagonal static Phase 2 (F2)
If the iVehicleArrivalChance parameter is set to 0 for the lanes of Phase 2, this phase may simply be skipped (Phase Skipping). This happens because Phase 2 is a diagonal (left-turn) phase and structurally has no parallel pedestrian crossings that would require its mandatory activation.

To guarantee that the phase starts to clear the existing queue and then terminates early (due to exceeding the Gap-Out timer in the absence of new cars), the following settings are required:

Parameters for Phase 2 lanes (lanes No. 3, 5 - creating the "flow gap" effect):
- eLoadProfile := E_LoadProfile.MANUAL
- iVehicleArrivalChance := 5 or 10 (low probability — 5-10%. This will generate 1-2 cars at the beginning, and then create "holes" in the traffic flow necessary for the Gap-Out timer to trigger).
- stTrafficGapTime_Empty := 3.0 seconds
- tTrPhaseFlowGapTime := 2.0 seconds

Critical trigger condition (presence of competing demand): 
For the adaptive system to decide to forcibly interrupt the current Phase 2, it must detect demand in other directions. Therefore, for the lanes of the next Phase 3 (lanes No. 7, 9), you must set:
- eLoadProfile := E_LoadProfile.MANUAL
- iVehicleArrivalChance := 80 or 90 (to guarantee the formation of a queue and create traffic demand).
- Generate pedestrian calls on crossings 1p and 2p, which run parallel to Phase 3.

Pedestrian condition for Phase 2: 
The condition is automatically met (demand is absent) since Phase 2 is diagonal and has no associated pedestrian crossings. The phase will not be delayed by pedestrians.

2. Configuring intersection and simulator parameters for triggering the adaptive intersection logic, specifically for skipping the diagonal static Phase 4 (F4)
To initiate the Phase Skipping algorithm, an absolute absence of both traffic and pedestrian demand is required.

Parameters for Phase 4 lanes (lanes No. 8, 10):
- eLoadProfile := E_LoadProfile.MANUAL
- iVehicleArrivalChance := 0 (car generation is completely stopped).

Critical conditions for the skipping algorithm: 
The system makes a decision to skip a phase by analyzing two criteria:
1. Pedestrian demand: Since Phase 4 is a diagonal (left turn) and structurally has no dependent pedestrian phases, this condition is automatically considered fulfilled (demand = 0).
2. Presence of competing traffic demand: There must strictly be traffic present on the lanes of the next traffic phase (Phase 1 - lanes No. 2, 4). If there is no request at all across the entire intersection, the controller might go into a waiting mode on the current phase (Rest in Green). The presence of demand on the lanes of Phase 1 stimulates the adaptive logic to dynamically "jump over" the empty Phase 4 to serve the queue on Phase 1 as quickly as possible.

3. Configuring intersection and simulator parameters for triggering the adaptive intersection logic, specifically the early termination of the straight static Phase 1 (F1)
Since Phase 1 is a straight (main) phase and has dependent pedestrian phases (3p and 4p), both the traffic flow and the state of pedestrian crossings must be considered for its early termination.

Parameters for Phase 1 lanes (lanes No. 2, 4 - creating the "flow gap" effect):
- eLoadProfile := E_LoadProfile.MANUAL
- iVehicleArrivalChance := 5 or 10 (to generate flow gaps required for Gap-Out triggering).
- stTrafficGapTime_Empty := 3.0 seconds
- tTrPhaseFlowGapTime := 2.0 seconds

Pedestrian condition for Phase 1 (CRITICALLY IMPORTANT):
Since pedestrian crossings 3p and 4p run parallel with Phase 1, the system will not allow the phase to be interrupted until the pedestrians finish crossing. Therefore, for a clean test of early termination, you must ensure that no pedestrian button is pressed on crossings 3p and 4p. (If there is a pedestrian call, Phase 1 can only terminate early AFTER the green light timings for pedestrians have finished).

Critical trigger condition (presence of competing demand):
For the lanes of the next Phase 2 (lanes No. 3, 5), you must set:
- eLoadProfile := E_LoadProfile.MANUAL
- iVehicleArrivalChance := 80 or 90 (to create demand and force the system to interrupt the empty Phase 1 as quickly as possible).

4. Configuring intersection and simulator parameters for triggering the adaptive intersection logic, specifically for skipping the straight static Phase 3 (F3)
To skip a straight phase, an absolute absence of both traffic and pedestrian demand is required, since Phase 3 has dependent pedestrian crossings (1p and 2p).

Parameters for Phase 3 lanes (lanes No. 7, 9):
- eLoadProfile := E_LoadProfile.MANUAL
- iVehicleArrivalChance := 0 (car generation on lanes No. 7 and 9 is completely stopped).

Critical conditions for the skipping algorithm:
1. Pedestrian demand: Mandatory absence of pedestrian calls. No button on crossings 1p and 2p should be pressed (and there should be no system requests from the schedule). If even a single pedestrian call is detected, the system will definitely activate Phase 3 (even with an absolute zero of cars) to let people cross.
2. Presence of competing traffic demand: There must strictly be traffic present on the lanes of the next phase (e.g., Phase 4 - lanes No. 8, 10). 
- For the lanes of Phase 4, set eLoadProfile := E_LoadProfile.MANUAL and iVehicleArrivalChance := 80 or 90. The presence of a queue on Phase 4 will give the system the "motivation" to jump over the empty Phase 3.
