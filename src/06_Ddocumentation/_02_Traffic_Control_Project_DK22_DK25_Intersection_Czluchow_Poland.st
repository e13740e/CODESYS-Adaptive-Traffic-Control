
(* ============================================================ *)
(* POU/FB/DUT/GVL: _02_Traffic_Control_Project_DK22_DK25_Intersection_Czluchow_Poland *)
(* Device/PLC Logic/Application/06_Ddocumentation *)
(* ============================================================ *)
Traffic Control Project for the DK22/DK25 Intersection in Czluchow (Poland).

**Plan-Table OF Contents:**

**1. Introductory information**
- 1.1. Project name
- 1.2. Geographical location and general characteristics
- 1.3. Purpose and intent of the documentation
- 1.4. Visual assessment of traffic intensity
**2. Transport structure of the intersection**
**2.1. Road DK22**
- 2.1.1. Exit lanes from road DK22
- 2.1.2. Entry lanes to road DK22
- 2.1.3. Interconnection of exit and entry lanes of DK22
**2.2. Road DK25**
- 2.2.1. Exit lanes from road DK25
- 2.2.2. Entry lanes to road DK25
- 2.2.3. Interconnection of exit and entry lanes of DK25
**2.3. General structural summary**
- 2.3.1. Quantitative ratios and lane types
- 2.3.2. Logical structural diagram of the intersection (Diagram 1.1. General intersection diagram)
**3. Traffic light system**
**3.1. Vehicular traffic lights**
- 3.1.1. Traffic light types (S-1, S-3c, S-3d, S-3e)
- 3.1.2. Signal states
- 3.1.3. Operating modes and time parameters
**3.2. Pedestrian and bicycle traffic lights**
- 3.2.1. Types and quantity
- 3.2.2. Operating modes and time parameters
- 3.2.3. Acoustic signaling
**4. Pedestrian and bicycle infrastructure**
**4.1. Pedestrian and bicycle crossings**
- 4.1.1. List and numbering of crossings (No. 1p, No. 2p, No. 3p, No. 4p)
- 4.1.2. Nominal and real crossability indicators
**4.2. Call and indication system**
- 4.2.1. Operating principle of activation buttons
- 4.2.2. Light and sound indication
- 4.2.3. Button behavior during waiting
- 4.2.4. Button behavior during active green phase
**5. Phase traffic control**
**5.1. General principles of phasing**
- 5.1.1. Structure and logic of phase control
**5.2. Main transport phases (static)**
- 5.2.1. Phase F1
- 5.2.2. Phase F2
- 5.2.3. Phase F3
- 5.2.4. Phase F4
**5.3. Additional transport phases (adaptive)**
- 5.3.1. Phase F2-3
- 5.3.2. Phase F4-1
**5.4. Pedestrian phases**
- 5.4.1. Parallel operation of transport and pedestrian phases
- 5.4.2. Pedestrian phase launch algorithm (LPI)
**5.5. Conflicting phase intersections**
- Description of conditional conflicts and priority rules (F1 & f3p, F3 & f2p)
**6. Full phase cycle of intersection operation (with illustrations)**
**6.1. Initial state of the intersection**
- 6.1.1. Diagram 1.2. Single-start intersection state (F1)
**6.2. List and description of all possible phase combinations (in order of cyclicity and maximum parallelism)**
- 6.2.1. Diagram 1.3.1.: F2 + F2-3
- 6.2.2. Diagram 1.3.2.: F3 + F2-3
- 6.2.3. Diagram 1.3.3.: F3 + F2-3 + f2p
- 6.2.4. Diagram 1.3.4.: F3 + f1p + f2p
- 6.2.5. Diagram 1.3.5.: F3 + f1p
- 6.2.6. Diagram 1.3.6.: F4 + F4-1
- 6.2.7. Diagram 1.3.7.: F1 + F4-1
- 6.2.8. Diagram 1.3.8.: F1 + F4-1 + f3p
- 6.2.9. Diagram 1.3.9.: F1 + f3p + f4p
- 6.2.10. Diagram 1.3.10.: F1 + f4p
**7. Automatic cyclic activation system for pedestrian phases**
**7.1. Purpose and operating principle**
**7.2. Operating modes**
- 7.2.1. Scheduled activation mode
- 7.2.2. Forced (dispatcher) activation mode
**7.3. Priority of modes and interaction with manual requests**
**8. Adaptive phase cycle control**
**8.1. Concept and purpose**
**8.2. Data sources**
- 8.2.1. Inductive loop detectors
- 8.2.2. Video analytics system
- 8.2.3. Mechanism for calculating queue "weight" (CurrentPhaseWeight)
- 8.2.3.1. Detection and classification
- 8.2.3.2. PCU coefficient assignment
**8.3. Adaptive control algorithms**
- 8.3.1. Level 1: Tactical decision on phase skipping (Phase Skipping)
- 8.3.2. Level 2: Data validation for strategic analysis
- 8.3.3. Level 3: Phase duration determination algorithm (Decision Matrix)
- 8.3.3.1. Extending the duration of the next phase (Phase Extension)
- Step 1: Calculation of load factors
- Step 2: Decision making based on priority matrix
- 8.3.3.2. Shortening the duration of the current active phase (Green-Termination)
- 8.3.4. Special scenarios for adaptive phase activation
**8.4. Subsystem integration: from a set of algorithms to a coherent system**
- 8.4.1. Interaction between Phase Skipping and adaptive phase activation
- 8.4.2. Integration with pedestrian crossing subsystem: the dual role of the signal
- 8.4.3. Integration with higher-level systems (SCADA/ITS)

****
**Chapter 1. Introductory information**
**1.1. Project name**
Traffic control project at the DK22/DK25 intersection in Czluchow (Poland).
**1.2. Geographical location and general characteristics**
The design object is the intersection of two national roads (Pol. *Droga Krajowa*, DK) in Czluchow:
- **Road DK22:** Runs in the "northeast -- southwest" direction.
- **Road DK25:** Runs in the "northwest -- southeast" direction.
The intersection is a complex traffic junction where traffic from **10 exit lanes** (five from each road) is directed into **4 entry lanes** (two per road).
**1.3. Purpose and intent of the documentation**
This document is the basic technical description of the traffic control system and is intended to solve the following engineering tasks:
- **Basis for software development:** Used to plan the architecture of the PLC program, its further decomposition into Program Organization Units (POU) and Function Blocks (FB) in the CODESYS development environment.
- **Technical reference:** Provides quick navigation in the functional and topological connections between system elements: traffic lanes, traffic light objects, pedestrian crossings, and regulation phases.
- **Basis for validation and testing:** Serves as a reference model for writing full technical documentation, describing Finite State Machine (FSM) logic, defining interfaces, and verifying system functionality during the testing stages.
**1.4. Visual assessment of traffic intensity**
Based on visual analysis, the following priority of traffic flows has been established:
- **Road DK22 (higher priority):** Characterized by significantly higher traffic intensity. Functions as a direct transit artery through the city, without significant turning obstacles.
- **Road DK25 (lower priority):** Characterized by lower traffic intensity. The route passes through dense urban development and contains a significant number of turning obstacles, which reduces flow speed.
**Chapter 2. Transport structure of the intersection**
**2.1. Road DK22**
**2.1.1. Exit lanes from road DK22**
Road DK22 has 5 exit lanes organized from two directions.
- **From the northeast direction (3 lanes):**
- **Lane No. 1 (22_NE_1_R_s_R_25_NW):** Right one-way lane. Directs traffic to the right into entry lane No. 4_IN of road DK25 (northwest direction).
- **Lane No. 2 (22_NE_2_C_s_C_22_SW):** Central one-way lane. Directs traffic straight into entry lane No. 2_IN of road DK22 (southwest direction).
- **Lane No. 3 (22_NE_2_L_s_L_25_SE):** Left one-way lane. Directs traffic to the left into entry lane No. 3_IN of road DK25 (southeast direction).
- **From the southwest direction (2 lanes):**
- **Lane No. 4 (22_SW_4_CR_d_C_22_NE_R_25_SE):** Right two-way lane. Directs traffic simultaneously in two directions: straight into entry lane No. 1_IN of road DK22 (northeast direction) and to the right into entry lane No. 3_IN of road DK25 (southeast direction).
- **Lane No. 5 (22_SW_5_L_s_L_25_NW):** Left one-way lane. Directs traffic to the left into entry lane No. 4_IN of road DK25 (northwest direction).
**2.1.2. Entry lanes to road DK22**
Road DK22 has 2 entry lanes organized to receive traffic flows from the intersection.
- **Entry lane No. 1_IN (22_NE_IN_1):** Located in the northeast direction.
- **Entry lane No. 2_IN (22_SW_IN_2):** Located in the southwest direction.
**2.1.3. Interconnection of exit and entry lanes of DK22**
Each entry lane of road DK22 is formed from three exit flows from different directions of the intersection.
+----------------------------------------+------------------------------------+
| **Entry lane (Receives traffic)**      | **From exit lane (Traffic source)**|
+:=======================================+:===================================+
| **No. 1_IN** (northeast direction)     | Lane No. 4 (DK22, southwest)       |
+----------------------------------------+------------------------------------+
|                                        | Lane No. 6 (DK25, southeast)       |
+----------------------------------------+------------------------------------+
|                                        | Lane No. 10 (DK25, northwest)      |
+----------------------------------------+------------------------------------+
| **No. 2_IN** (southwest direction)     | Lane No. 2 (DK22, northeast)       |
+----------------------------------------+------------------------------------+
|                                        | Lane No. 8 (DK25, southeast)       |
+----------------------------------------+------------------------------------+
|                                        | Lane No. 9 (DK25, northwest)       |
+----------------------------------------+------------------------------------+

****
**2.2. Road DK25**
**2.2.1. Exit lanes from road DK25**
Road DK25 has 5 exit lanes organized from two directions.
- **From the southeast direction (3 lanes):**
- **Lane No. 6 (25_SE_6_R_s_R_22_NE):** Right one-way lane. Directs traffic to the right into entry lane No. 1_IN of road DK22 (northeast direction).
- **Lane No. 7 (25_SE_7_C_s_C_25_NW):** Central one-way lane. Directs traffic straight into entry lane No. 4_IN of road DK25 (northwest direction).
- **Lane No. 8 (25_SE_8_L_s_L_22_SW):** Left one-way lane. Directs traffic to the left into entry lane No. 2_IN of road DK22 (southwest direction).
- **From the northwest direction (2 lanes):**
- **Lane No. 9 (25_NW_9_CR_d_C_25_SE_R_22_SW):** Right two-way lane. Directs traffic simultaneously in two directions: straight into entry lane No. 3_IN of road DK25 (southeast direction) and to the right into entry lane No. 2_IN of road DK22 (southwest direction).
- **Lane No. 10 (25_NW_10_L_s_L_22_NE):** Left one-way lane. Directs traffic to the left into entry lane No. 1_IN of road DK22 (northeast direction).
**2.2.2. Entry lanes to road DK25**
Road DK25 has 2 entry lanes organized to receive traffic flows from the intersection.
- **Entry lane No. 3_IN (25_SE_IN_3):** Located in the southeast direction.
- **Entry lane No. 4_IN (25_NW_IN_4):** Located in the northwest direction.
**2.2.3. Interconnection of exit and entry lanes of DK25**
Each entry lane of road DK25 is formed from three exit flows from different directions of the intersection.
+----------------------------------------+------------------------------------+
| **Entry lane (Receives traffic)**      | **From exit lane (Traffic source)**|
+:=======================================+:===================================+
| **No. 3_IN** (southeast direction)     | Lane No. 3 (DK22, northeast)       |
+----------------------------------------+------------------------------------+
|                                        | Lane No. 4 (DK22, southwest)       |
+----------------------------------------+------------------------------------+
|                                        | Lane No. 9 (DK25, northwest)       |
+----------------------------------------+------------------------------------+
| **No. 4_IN** (northwest direction)     | Lane No. 1 (DK22, northeast)       |
+----------------------------------------+------------------------------------+
|                                        | Lane No. 5 (DK22, southwest)       |
+----------------------------------------+------------------------------------+
|                                        | Lane No. 7 (DK25, southeast)       |
+----------------------------------------+------------------------------------+

**2.3. General structural summary**
**2.3.1. Quantitative ratios and lane types**
General structure of traffic lanes at the intersection:
- **Roads:** 2 (DK22, DK25).
- **Traffic directions:** 4 (two per road).
- **Entry lanes:** 4 (one for each direction).
- **Exit lanes:** 10, including:
- **8 one-way lanes:**
- 2 right lanes (traffic only to the right).
- 2 central lanes (traffic only straight).
- 4 left lanes (traffic only to the left).
- **2 two-way lanes:**
- Lanes No. 4 and No. 9, which allow traffic simultaneously straight and to the right.
The quantitative difference between 10 exit lanes and 12 lane routings (3 for each of the 4 entry lanes) is explained by the presence of two two-way exit lanes, each of which generates two traffic flows.
**2.3.2. Logical structural diagram of the intersection**
General topology of lanes, their identifiers and traffic directions are visualized in the diagram below.
[PLACE FOR DIAGRAM 1.1. GENERAL INTERSECTION DIAGRAM]
*(Description for the diagram: The diagram must show roads DK22 and DK25, all 10 exit and 4 entry lanes with their numbers and identifiers, as well as arrows showing all possible traffic trajectories according to the description above.)*

****
**Chapter 3. Traffic light system**
**3.1. Vehicular traffic lights**
To regulate vehicular traffic from 10 exit lanes, 10 logical traffic light groups are used. Each group is physically duplicated: one traffic light is installed in the upper zone above the traffic lane, the second --- in the lower lateral zone (on the right for straight/right directions, on the left for left directions).
**3.1.1. Traffic light types**
The following types of three-color vehicular traffic lights are used at the intersection:
+---------------+-------------------------+-------------------------+-------------------------+-------------------------+
| **Feature**   | **S-1 - general         | **S-3c -- "straight"**  | **S-3d -- "right"**     | **S-3e -- "left"**      |
|               | signal**                |                         |                         |                         |
+:=============:+=========================+=========================+=========================+=========================+
| > **Purpose** | Controls all vehicles   | Controls only vehicles  | Controls right turn;    | Controls left turn;     |
|               | before the signal,      | going straight;         | used for separated      | provides a protected    |
|               | regardless of direction.| allocates a conflict-   | right-turn lanes or     | left-turn maneuver.     |
|               |                         | free phase for          | islands.                |                         |
|               |                         | longitudinal traffic.   |                         |                         |
+---------------+-------------------------+-------------------------+-------------------------+-------------------------+
| > **Green     | Permission to enter     | Arrow ↑ --- gives       | Arrow → --- allows right| Arrow ← --- protected   |
| signal**      | without guarantee of    | collision-free          | turn without conflict   | left turn; does not     |
|               | conflict-free turns;    | (conflict-free)         | (driver doesn't cross   | allow U-turn (this      |
|               | driver evaluates        | straight passage;       | other vehicles;         | requires S-3f/g).       |
|               | conflicts (S-1 does not | transverse and oncoming | separated pedestrian    |                         |
|               | guarantee transverse/   | traffic is blocked.     | traffic is coordinated  |                         |
|               | oncoming traffic is     |                         | by controller logic).   |                         |
|               | stopped).               |                         |                         |                         |
+---------------+-------------------------+-------------------------+-------------------------+-------------------------+
| > **Red /     | Standard three colors   | Red/yellow arrows ↑:    | Red/yellow arrows →:    | Red/yellow arrows ←:    |
| yellow**      | --- prohibit or warn of | same prohibitive/       | apply only to the       | apply only to the       |
|               | signal change.          | warning meanings, but   | right-turn trajectory.  | left turn.              |
|               |                         | apply only to straight  |                         |                         |
|               |                         | traffic.                |                         |                         |
+---------------+-------------------------+-------------------------+-------------------------+-------------------------+
| > **Visual    | Three round lenses Ø ≈  | Three round lenses Ø ≈  | Three round lenses Ø ≈  | Three round lenses Ø ≈  |
| form**        | 300 mm (vertically      | 300 mm with arrow ↑ on  | 300 mm with arrow → on  | 300 mm with arrow ← on  |
|               | "red-yel-grn").         | each (vertically        | each (vertically        | each (vertically        |
|               |                         | "red-yel-grn").         | "red-yel-grn").         | "red-yel-grn").         |
+---------------+-------------------------+-------------------------+-------------------------+-------------------------+
| > **Control   | General control:        | Selective, conflict-free| Selective, conflict-free| Selective, conflict-free|
| type**        | enables/disables traffic| enablement of straight  | enablement of right     | enablement of left      |
|               | in all flow directions. | traffic; other phases   | turn; allows "green     | turn; prohibits U-turn. |
|               |                         | are controlled by       | wave" for right-turning |                         |
|               |                         | separate signals.       | flows regardless of     |                         |
|               |                         |                         | other phases.           |                         |
+---------------+-------------------------+-------------------------+-------------------------+-------------------------+
| > **Practical | Standard intersections  | Inter-cycle "STRAIGHT   | Longer or early "green" | Protected left turn     |
| application** | where flow sequence is  | ONLY" in multi-phase    | for right turn on a     | across active oncoming  |
|               | determined by phases/   | schemes (e.g., when     | separated lane,         | traffic; often at       |
|               | priorities, and "green" | left/right turns have   | minimizes delays and    | multi-lane intersections|
|               | for left/right turns    | own phases).            | conflicts with          | or near tram tracks,    |
|               | often remains           |                         | pedestrians.            | where collisional       |
|               | collisional.            |                         |                         | (conflict) trajectories |
|               |                         |                         |                         | are particularly        |
|               |                         |                         |                         | dangerous.              |
+---------------+-------------------------+-------------------------+-------------------------+-------------------------+
**3.1.2. Signal states**
- **🔴 Red:** Traffic prohibited.
- **🟡 Yellow:** Attention, prepare for signal change.
- **🟢 Green:** Traffic permitted.
**3.1.3. Operating modes and time parameters**
Traffic lights function in two main modes:
1.  **Standard four-phase mode:** Sequential change of signals to control traffic with the following normative time parameters:
- **Phase 1:** 🔴 **Red** (traffic prohibited). The duration of this phase is variable, as it depends on the total duration of active phases for other directions within the adaptive control cycle.
- **Phase 2:** 🔴🟡 **Red + Yellow** (duration **1 second**) --- prepare to start moving.
- **Phase 3:** 🟢 **Green** (base duration **30 seconds**) --- traffic permitted.
- **Phase 4:** 🟡 **Yellow** (duration **3 seconds**) --- prepare to stop / complete maneuver.
2.  **Emergency single-phase mode:** Flashing yellow signal.
- **Purpose:** Informs that the traffic light is temporarily not regulating traffic. Drivers must follow priority road signs.
- **Use cases:** System technical malfunction, transition to manual control, night mode with low traffic intensity, maintenance work.
**3.2. Pedestrian and bicycle traffic lights**
**3.2.1. Types and quantity**
Two-color traffic lights are installed at the intersection to regulate pedestrian and bicycle traffic.
- **Logical traffic light groups:** 4 (one for each pedestrian crossing).
- **Physical traffic lights:** 32.
- Each logical group is duplicated 8 times to ensure full visual coverage.
- Out of 8 physical traffic lights at one crossing:
- 4 are intended for pedestrians.
- 4 are intended for bicyclists (serving the adjacent bicycle lane).
- All 8 traffic lights of one group operate synchronously as a single logical unit.
**3.2.2. Operating modes and time parameters**
- **Signals:**
- **🔴 Red:** Traffic prohibited.
- **🟢 Green:** Traffic permitted.
- **Operating modes:**
1.  **Standard two-phase mode:**
- **Phase 1:** 🔴 Red (traffic prohibited). The duration of this phase is variable, as it depends on the total duration of active phases for other directions within the adaptive control cycle.
- **Phase 2:** 🟢 Green (traffic permitted). The total duration of the green phase is **15 seconds** and consists of two sequential states:
- **Stable green signal:** duration **12 seconds**. Allows pedestrians to start crossing.
- **Flashing green signal:** duration **3 seconds**. Warns of the imminent end of crossing permission; entering the crossing is prohibited, but those already on the roadway are allowed to complete it.
2.  **Emergency mode:**
- When the entire system switches to emergency mode (flashing yellow for vehicles), pedestrian traffic lights turn off and switch to a **passive (dark) state**. In this case, they do not regulate traffic.
**3.2.3. Acoustic signaling**
Acoustic signaling accompanying the green phase has clear technical characteristics that comply with Polish accessibility standards, accompanying the green phase to inform pedestrians, particularly the visually impaired.
- **During stable green signal:** A standard pulsed sound signal is activated.
- **During flashing green signal:** The sound signal changes to attract attention.
+-------------------------+-------------------------+----------------------------------------------------------------+
| Characteristic          | Standard value          | Technical details and purpose                                  |
+:========================+:========================+:===============================================================+
| **Frequency (Tone)**    | **880 Hz** (with ±5%    | This is the standard tone for crossing a roadway, clearly      |
|                         | tolerance).             | audible against city noise.                                    |
+-------------------------+-------------------------+----------------------------------------------------------------+
| **Tempo (Rhythm)**      | **Stable green:**       | Doubling the rhythm speed is a key signal for the pedestrian   |
|                         |                         | about the end of the permitted crossing time and the need to   |
|                         | 5 Hz (pulse every 200   | complete the maneuver.                                         |
|                         | ms).                    |                                                                |
|                         |                         |                                                                |
|                         | **Flashing green:**     |                                                                |
|                         |                         |                                                                |
|                         | 10 Hz (pulse every 100  |                                                                |
|                         | ms).                    |                                                                |
+-------------------------+-------------------------+----------------------------------------------------------------+
| **Volume (Sound         | **50--90 dB(A)**,       | The system automatically adjusts volume based on ambient noise |
| level)**                | adaptive.               | levels. This ensures signal audibility without creating        |
|                         |                         | excessive noise pollution.                                     |
+-------------------------+-------------------------+----------------------------------------------------------------+

****
**Chapter 4. Pedestrian and bicycle infrastructure**
**4.1. Pedestrian and bicycle crossings**
**4.1.1. List and numbering of crossings**
Four pedestrian crossings are organized at the intersection, crossing all four road directions. Each crossing is equipped with an adjacent lane for bicyclists.
- **Crossing No. 1p:** Crosses road DK22 from the northeast direction.
- **Crossing No. 2p:** Crosses road DK22 from the southwest direction.
- **Crossing No. 3p:** Crosses road DK25 from the southeast direction.
- **Crossing No. 4p:** Crosses road DK25 from the northwest direction.
**4.1.2. Nominal and real crossability indicators**
Two indicators of intersection with traffic flows are defined for each crossing:
- **Nominal crossability:** Number of physical lanes (entry and exit) crossed by the pedestrian.
- **Real crossability:** Total number of traffic flows passing through these lanes.
**Detailed crossability analysis for each crossing:**
- **Crossing No. 1p (road DK22, northeast direction):**
- Crosses **three exit lanes** from road DK22:
- No. 1 (22_NE_1_R_s_R_25_NW)
- No. 2 (22_NE_2_C_s_C_22_SW)
- No. 3 (22_NE_2_L_s_L_25_SE)
- Crosses **one entry lane** No. 1_IN (22_NE_IN_1), through which pass **three traffic flows** from lanes:
- No. 4 (22_SW_4_CR_d_C_22_NE_R_25_SE)
- No. 6 (25_SE_6_R_s_R_22_NE)
- No. 10 (25_NW_10_L_s_L_22_NE)
- **Crossing No. 2p (road DK22, southwest direction):**
- Crosses **two exit lanes** from road DK22:
- No. 4 (22_SW_4_CR_d_C_22_NE_R_25_SE)
- No. 5 (22_SW_5_L_s_L_25_NW)
- Crosses **one entry lane** No. 2_IN (22_SW_IN_2), through which pass **three traffic flows** from lanes:
- No. 2 (22_NE_2_C_s_C_22_SW)
- No. 8 (25_SE_8_L_s_L_22_SW)
- No. 9 (25_NW_9_CR_d_C_25_SE_R_22_SW)
- **Crossing No. 3p (road DK25, southeast direction):**
- Crosses **three exit lanes** from road DK25:
- No. 6 (25_SE_6_R_s_R_22_NE)
- No. 7 (25_SE_7_C_s_C_25_NW)
- No. 8 (25_SE_8_L_s_L_22_SW)
- Crosses **one entry lane** No. 3_IN (25_SE_IN_3), through which pass **three traffic flows** from lanes:
- No. 3 (22_NE_2_L_s_L_25_SE)
- No. 4 (22_SW_4_CR_d_C_22_NE_R_25_SE)
- No. 9 (25_NW_9_CR_d_C_25_SE_R_22_SW)
- **Crossing No. 4p (road DK25, northwest direction):**
- Crosses **two exit lanes** from road DK25:
- No. 9 (25_NW_9_CR_d_C_25_SE_R_22_SW)
- No. 10 (25_NW_10_L_s_L_22_NE)
- Crosses **one entry lane** No. 4_IN (25_NW_IN_4), through which pass **three traffic flows** from lanes:
- No. 1 (22_NE_1_R_s_R_25_NW)
- No. 5 (22_SW_5_L_s_L_25_NW)
- No. 7 (25_SE_7_C_s_C_25_NW)
**Summary table of crossability indicators:**
+------------+--------+-----------------+-------------------------+----------------------+
| Number     | Road   | Direction       | Nominal crossability    | Real crossability    |
|            |        |                 |                         |                      |
| of         |        |                 | (number of lanes)       | (number of flows)    |
| crossing   |        |                 |                         |                      |
+:===========+:=======+:================+:========================+:=====================+
| **No. 1p** | DK22   | Northeast       | 4                       | 6                    |
+------------+--------+-----------------+-------------------------+----------------------+
| **No. 2p** | DK22   | Southwest       | 3                       | 5                    |
+------------+--------+-----------------+-------------------------+----------------------+
| **No. 3p** | DK25   | Southeast       | 4                       | 6                    |
+------------+--------+-----------------+-------------------------+----------------------+
| **No. 4p** | DK25   | Northwest       | 3                       | 5                    |
+------------+--------+-----------------+-------------------------+----------------------+
**4.2. Call and indication system**
**4.2.1. Operating principle of activation buttons**
Manual request for the green phase for pedestrians and bicyclists is made using specialized buttons.
- **Location:** Buttons are installed on poles, two on each side of the crossing and two more on the dividing island.
- **Quantity:**
- 6 buttons for each of the 4 crossings.
- **24 buttons** --- total number at the intersection.
- **Operating principle:** Each button operates in pulse mode. Pressing it generates a system request to activate the corresponding pedestrian phase. The request is placed in a waiting queue and is executed at the earliest permissible position in the general phase cycle, which guarantees conflict-free activation of the green signal.
**4.2.2. Light and sound indication**
The system provides clear user feedback via built-in indicators.
- **Press confirmation:** At the moment the button is pressed, a single sound signal is emitted --- an electronic "beep". This is a very short pulse (50-100 ms) with a frequency in the 1000-1200 Hz range, distinctly different from the main 880 Hz tone to avoid confusion. Simultaneously, the button's light indicator turns on, confirming the request registration.
- **Waiting state indication:**
- **The button that was pressed:** After release, its light indicator switches to **flashing** mode.
- **Other buttons of the same crossing:** Simultaneously with the first press, the light indicators of all other buttons of this crossing turn on in **continuous (static) glowing** mode. This informs all traffic participants that the waiting phase is already activated.
- **Indication shutdown:** All light indicators (both flashing and static) on the buttons of one crossing turn off synchronously at the moment the green signal for this crossing is activated.
**4.2.3. Button behavior during waiting**
The indication logic allows multiple users to receive confirmation of their request.
- If the waiting phase is already active (one button flashes, the rest glow continuously), pressing any of the continuously glowing buttons will also switch its indicator to flashing mode.
- Thus, theoretically all six buttons of one crossing can simultaneously be in flashing mode until the green phase is activated.
**4.2.4. Button behavior during active green phase (Blocking)**
To optimize intersection throughput and prevent "phantom calls", the system includes a built-in hardware mechanism for blocking buttons:
- **Ignoring presses:** If the pedestrian phase at a certain crossing is already active (solid or blinking green light is on), any physical button presses at this crossing are forcibly ignored by the system. Such requests are not intercepted and are not stored in memory (latches).
- **Purpose of the mechanism:** This prevents situations where a pedestrian, while crossing the road on a green light, presses the button, which would lead to the formation of a false request and a pointless reactivation of the green light for this crossing in the next cycle.
- **Exception for automation:** It is important to note that this blocking applies exclusively to physical buttons. System requests (for example, cyclic activation by a daily schedule or forced calls from a dispatcher) are not subject to this blocking and are guaranteed to pass through the aggregator at any time.

****
**Chapter 5. Phase traffic control**
**5.1. General principles of phasing**
Phase distribution is a structured principle by which the movement of various participants (vehicles, pedestrians, bicyclists) at an intersection is divided into sequential, mutually non-conflicting time intervals called **phases**. Each phase is a separate stage during which movement is allowed only for specific directions or participants, while others are stopped to guarantee safety. Phase control is performed by central logic (in the PLC), which activates the appropriate traffic lights according to time parameters or events.
**5.1.1. Structure and logic of phase control**
Phase control at the intersection is implemented in two modes:
- **Static:** Applied for main transport phases. Prescribes exclusively sequential, non-intersecting operation, where only one phase can be active at any given moment.
- **Adaptive:** Allows conditional parallelism of phases that do not have spatial conflict, considering the logic of intersecting directions.
The intersection implements a combined phase configuration, including **6 transport** and **4 pedestrian phases**.
**5.2. Main transport phases (static) --- 4 pcs.**
The main phases are mutually exclusive: at any specific moment, only one of them can be active. Each phase includes two traffic lights that control two exit lanes.
**5.2.1. Phase F1**
- **Phase composition:**
- Lane No. 2 (22_NE_2_C_s_C_22_SW): central one-way lane directing straight to the entry lane of road DK22 in the southwest direction No. 2_IN (22_SW_IN_2).
- Lane No. 4 (22_SW_4_CR_d_C_22_NE_R_25_SE): right two-way lane with equivalent simultaneous directing: straight to the entry lane of road DK22 in the northeast direction No. 1_IN (22_NE_IN_1) and directing right to the entry lane of road DK25 in the southeast direction No. 3_IN (25_SE_IN_3)
- **Logic details:** Phase F1 provides direct passage of vehicles in two directions along road DK22, and also allows conditional movement to the right from two-way lane No. 4. Right turn from lane No. 4 is performed in conditional mode and is not guaranteed to be conflict-free, as it may intersect with the active green phase of pedestrian crossing No. 3p on road DK25. This traffic mode is implemented thanks to an **S-1** type traffic light (general signal) installed on lane No. 4, which controls all traffic moving in the corresponding direction, regardless of the maneuver. The S-1 type traffic light allows movement without guaranteeing the absence of conflicts (collision-free) during turns. The driver, guided by S-1 signals, is obliged to independently assess the conflict of their maneuver, since this type of traffic light does not guarantee stopping oncoming or transverse vehicular or pedestrian traffic.
**5.2.2. Phase F2**
- **Phase composition:**
- Lane No. 3 (22_NE_2_L_s_L_25_SE): left one-way lane directing left to the entry lane of road DK25 in the southeast direction No. 3_IN (25_SE_IN_3).
- Lane No. 5 (22_SW_5_L_s_L_25_NW): left one-way lane directing left to the entry lane of road DK25 in the northwest direction No. 4_IN (25_NW_IN_4).
- **Logic details:** Phase F2 provides passage for vehicles in the direction of a diagonal left turn in two directions from road DK22.
**5.2.3. Phase F3**
- **Phase composition:**
- Lane No. 7 (25_SE_7_C_s_C_25_NW): central one-way lane directing straight to the entry lane of road DK25 in the northwest direction No. 4_IN (25_NW_IN_4).
- Lane No. 9 (25_NW_9_CR_d_C_25_SE_R_22_SW): right two-way lane with equivalent simultaneous directing: straight to the entry lane of road DK25 in the southeast direction No. 3_IN (25_SE_IN_3) and directing right to the entry lane of road DK22 in the southwest direction No. 2_IN (22_SW_IN_2).
- **Logic details:** Phase F3 provides direct passage of vehicles in two directions along road DK25, and also allows conditional movement to the right from two-way lane No. 9. Right turn from lane No. 9 is performed in conditional mode and is not guaranteed to be conflict-free, as it may intersect with the active green phase of pedestrian crossing No. 2p on road DK22. This traffic mode is implemented thanks to an **S-1** type traffic light (general signal) installed on lane No. 9, which controls all traffic moving in the corresponding direction, regardless of the maneuver. The S-1 type traffic light allows movement without guaranteeing the absence of conflicts (collision-free) during turns. The driver, guided by S-1 signals, is obliged to independently assess the conflict of their maneuver, since this type of traffic light does not guarantee stopping oncoming or transverse vehicular or pedestrian traffic.
**5.2.4. Phase F4**
- **Phase composition:**
- Lane No. 8 (25_SE_8_L_s_L_22_SW): left one-way lane directing left to the entry lane of road DK22 in the southwest direction No. 2_IN (22_SW_IN_2).
- Lane No. 10 (25_NW_10_L_s_L_22_NE): left one-way lane directing left to the entry lane of road DK22 in the northeast direction No. 1_IN (25_NE_IN_1).
- **Logic details:** Phase F4 provides passage for vehicles in the direction of a diagonal left turn in two directions from road DK25.
**5.3. Additional transport phases (adaptive) --- 2 pcs.**
These phases control separate right lanes for tangent turning and can be conditionally activated in parallel with the main ones.
**5.3.1. Phase F2-3**
- **Phase composition:**
- Lane No. 6 (25_SE_6_R_s_R_22_NE): right one-way lane directing right to the entry lane of road DK22 in the northeast direction No. 1_IN (25_NE_IN_1)
- **Adaptivity logic details:**
1.  **Start:** Transport phase F2-3 of the intersection provides conditionally-parallel regulation of vehicle movement from separate right lane No. 6 of road DK25 in the right direction. This transport phase of the intersection is not isolated in its functional purpose, but implements adaptive parallel operation relative to other transport phases of the intersection. According to the phase cyclic plan of the intersection, phase F2-3 is activated simultaneously with phase F2 for conflict-free parallel traffic control in the direction of movement along lane No. 6 (road DK25) relative to diagonal lanes No. 3 and No. 5 (road DK22). Thus, the green phase of the traffic light of transport lane No. 6, controlled by phase F2-3, is conditionally and parallelly activated simultaneously with the green phases of the traffic lights of lanes No. 3 and No. 5, controlled by transport phase F2.
2.  **Prolongation condition:** Immediately before the end of green phase F2, the system checks the call state (waiting for activation) of the green pedestrian phase at pedestrian crossing f1p (across the northeast direction of road DK22):
- **If pedestrian phase f1p is activated (there is a request)**, transport phase F2-3 ends synchronously with phase F2. That is, the green phase of the traffic lights ends simultaneously for all lanes of transport phases F2 and F2-3.
- **If pedestrian phase f1p is not activated (no request for activation)**, transport phase F2-3 continues the operation of the green phase of lane No. 6, parallelly and continuously, during the entire period of the next main transport phase F3. In this case, the green phase of lane No. 6 continues parallelly during the operation of intermediate traffic light phases:
- yellow traffic light phase of lanes No. 3 and No. 5 of transport phase F2;
- red-yellow traffic light phase of lanes No. 7 and No. 9 of transport phase F3;
- green traffic light phase of lanes No. 7 and No. 9 of transport phase F3.
> In this case (provided the operation continues), transport phase F2-3 ends simultaneously with phase F3. The green phases of these two phases end synchronously, and their yellow phases are activated and end simultaneously.
3.  **End:** With the prolongation of transport phase F2-3 (lane No. 6), together with main phase F3, full two-way traffic control straight and to the right along road DK25 is provided at the intersection.
**5.3.2. Phase F4-1**
- **Phase composition:**
- Lane No. 1 (22_NE_1_R_s_R_25_NW): right one-way lane directing right to the entry lane of road DK25 in the northwest direction No. 4_IN (25_NW_IN_4)
- **Adaptivity logic details:**
1.  **Start:** Transport phase F4-1 of the intersection provides conditionally-parallel regulation of vehicle movement from separate right lane No. 1 of road DK22 in the right direction. This transport phase of the intersection is not isolated in its functional purpose, but implements adaptive parallel operation relative to other transport phases of the intersection. According to the phase cyclic plan of the intersection, phase F4-1 is activated simultaneously with phase F4 for conflict-free parallel traffic control in the direction of movement along lane No. 1 (road DK22) relative to diagonal transport lanes No. 8 and No. 10 (road DK25). Thus, the green phase of the traffic light of transport lane No. 1, controlled by phase F4-1, is conditionally and parallelly activated simultaneously with the green phases of the traffic lights of lanes No. 8 and No. 10, controlled by transport phase F4.
2.  **Prolongation condition:** Immediately before the end of green phase F4, the system checks the call state (waiting for activation) of the green pedestrian phase at pedestrian crossing f4p (across the northwest direction of road DK25):
- **If pedestrian phase f4p is activated (there is a request)**, transport phase F4-1 ends synchronously with phase F4. That is, the green phase of the traffic lights ends simultaneously for all lanes of transport phases F4 and F4-1.
- **If pedestrian phase f4p is not activated (no request for activation)**, transport phase F4-1 continues the operation of the green phase of lane No. 1, parallelly and continuously, during the entire period of the next main transport phase F1. In this case, the green phase of lane No. 1 continues parallelly during the operation of intermediate traffic light phases:
- yellow traffic light phase of lanes No. 8 and No. 10 of transport phase F4;
- red-yellow traffic light phase of lanes No. 2 and No. 4 of transport phase F1;
- green traffic light phase of lanes No. 2 and No. 4 of transport phase F1.
> In this case (provided the operation continues), transport phase F4-1 ends simultaneously with phase F1. The green phases of these two phases end synchronously, and their yellow phases are activated and end simultaneously.
3.  **End:** With the prolongation of transport phase F4-1 (lane No. 1), together with main phase F1, full two-way traffic control straight and to the right along road DK22 is provided at the intersection.
**5.4. Pedestrian phases --- 4 pcs.**
- **f1p:** Pedestrian crossing No. 1p (road DK22, northeast direction).
- **f2p:** Pedestrian crossing No. 2p (road DK22, southwest direction).
- **f3p:** Pedestrian crossing No. 3p (road DK25, southeast direction).
- **f4p:** Pedestrian crossing No. 4p (road DK25, northwest direction).
**5.4.1. Parallel operation of transport and pedestrian phases**
- With main transport phase **F1**, pedestrian phases **f3p** and/or **f4p** can be launched simultaneously.
- With main transport phase **F3**, pedestrian phases **f1p** and/or **f2p** can be launched simultaneously.
**5.4.2. Pedestrian phase launch algorithm (LPI)**
To increase safety, a Leading Pedestrian Interval (LPI) mechanism is implemented.
- **Launch moment:** Pedestrian phases receive a green signal at the moment the previous transport phase (F4 or F2) switches from yellow to red, and the next parallel transport phase (F1 or F3) switches from red to red-yellow.
- **Advantages:**
1.  **Safety (LPI):** Pedestrians start moving a few seconds earlier than transport, becoming more visible to drivers.
2.  **Efficiency:** Using the interphase interval allows pedestrians to move without additional delays.
3.  **Implementation simplicity:** Clear launch logic by the start pulse of the transport phase.
- **Rejected option (waiting for green transport):** This option was rejected due to the loss of the LPI safety effect. The leading start of pedestrians is a key mechanism that ensures their unconditional priority at conditionally conflicting intersections (F1+f3p and F3+f2p), where movement is simultaneously allowed for both transport and pedestrians.
**5.5. Detailed description of phase intersections in conditionally conflicting states**
The phase cycle predominantly provides conflict-free movement, however, two phase intersections are provided where priority is regulated by Traffic Rules.
1.  **Transport phase F1 and pedestrian phase f3p:**
- **Intersection description:** Logical (by time) and physical (by lane) intersection occurs during the simultaneous operation of the green signal for pedestrian crossing **f3p** and the green signal for transport lane **No. 4** (right turn from DK22 to DK25).
- **Regulation:** At this moment, a situation of simultaneously allowed movement for two cross directions arises. According to Traffic Rules, the priority of movement belongs to **pedestrians**.
2.  **Transport phase F3 and pedestrian phase f2p:**
- **Intersection description:** Logical and physical intersection occurs during the simultaneous operation of the green signal for pedestrian crossing **f2p** and the green signal for transport lane **No. 9** (right turn from DK25 to DK22).
- **Regulation:** At this moment, a situation of simultaneously allowed movement for two cross directions arises. According to Traffic Rules, the priority of movement belongs to **pedestrians**.

****
**Chapter 6. Full phase cycle of intersection operation**
This chapter describes all possible combinations of simultaneous phase operation at the intersection.
The system is optimized in such a way that at any given time, the following are active:
- **Minimum two phases** in the variants:
- Main transport phase + adaptive transport phase.
- Main straight transport phase + pedestrian phase.
- **Maximum three phases** in the variants:
- Main straight transport phase + adaptive transport phase + pedestrian phase (parallel to the main straight, on the other side of the intersection from the adaptive phase).
- Main straight transport phase + two pedestrian phases parallel to it.
**6.1. Initial state of the intersection:**
**6.1.1. Diagram 1.2. Single-start intersection state (F1)**
- **Description:** This diagram displays the state of the intersection at the time of its first launch or after a system reboot. Only one main transport phase F1 is active, providing movement straight along road DK22. This state is single-use and is not included in the further standard cyclic list.
- **Active phases:** **F1**.
[PLACE FOR DIAGRAM 1.2]
**6.2. List and description of all possible phase combinations**
Below is a list of all possible combinations of parallel phase operation in order of their potential cyclicity.
**6.2.1. Diagram: F2 + F2-3**
- **Description:** Main diagonal phase F2 (left turn from lanes No. 3 and No. 5 of road DK22) works simultaneously with adaptive phase F2-3 (right turn from lane No. 6 of road DK25).
- **Active phases:** **F2, F2-3**.
[PLACE FOR DIAGRAM 1.3.1]
**6.2.2. Diagram: F3 + F2-3**
- **Description:** Main straight phase F3 (straight movement along lanes No. 7 and No. 9 of road DK25) works simultaneously with prolonged adaptive phase F2-3 (right turn from lane No. 6 of road DK25).
- **Active phases:** **F3, F2-3**.
[PLACE FOR DIAGRAM 1.3.2]
**6.2.3. Diagram: F3 + F2-3 + f2p**
- **Description:** Maximum load for this direction. The parallel pedestrian phase f2p (crossing No. 2p across road DK22) is added to the "F3 + F2-3" combination.
- **Active phases:** **F3, F2-3, f2p**.
[PLACE FOR DIAGRAM 1.3.3]
**6.2.4. Diagram: F3 + f1p + f2p**
- **Description:** Main straight phase F3 works simultaneously with two parallel pedestrian phases f1p (crossing No. 1p) and f2p (crossing No. 2p) crossing road DK22 on both sides.
- **Active phases:** **F3, f1p, f2p**.
[PLACE FOR DIAGRAM 1.3.4]
**6.2.5. Diagram: F3 + f1p**
- **Description:** Main straight phase F3 works simultaneously with one pedestrian phase f1p (crossing No. 1p across road DK22).
- **Active phases:** **F3, f1p**.
[PLACE FOR DIAGRAM 1.3.5]
**6.2.6. Diagram: F4 + F4-1**
- **Description:** Main diagonal phase F4 (left turn from lanes No. 8 and No. 10 of road DK25) works simultaneously with adaptive phase F4-1 (right turn from lane No. 1 of road DK22).
- **Active phases:** **F4, F4-1**.
[PLACE FOR DIAGRAM 1.3.6]
**6.2.7. Diagram: F1 + F4-1**
- **Description:** Main straight phase F1 (straight movement along lanes No. 2 and No. 4 of road DK22) works simultaneously with prolonged adaptive phase F4-1 (right turn from lane No. 1 of road DK22).
- **Active phases:** **F1, F4-1**.
[PLACE FOR DIAGRAM 1.3.7]
**6.2.8. Diagram: F1 + F4-1 + f3p**
- **Description:** Maximum load for this direction. The parallel pedestrian phase f3p (crossing No. 3p across road DK25) is added to the "F1 + F4-1" combination.
- **Active phases:** **F1, F4-1, f3p**.
[PLACE FOR DIAGRAM 1.3.8]
**6.2.9. Diagram: F1 + f3p + f4p**
- **Description:** Main straight phase F1 works simultaneously with two parallel pedestrian phases f3p (crossing No. 3p) and f4p (crossing No. 4p) crossing road DK25 on both sides.
- **Active phases:** **F1, f3p, f4p**.
[PLACE FOR DIAGRAM 1.3.9]
**6.2.10. Diagram: F1 + f4p**
- **Description:** Main straight phase F1 works simultaneously with one pedestrian phase f4p (crossing No. 4p across road DK25).
- **Active phases:** **F1, f4p**.
[PLACE FOR DIAGRAM 1.3.10]

****
**Chapter 7. Automatic cyclic activation system for pedestrian phases**
**7.1. Purpose and operating principle**
In addition to the standard pedestrian phase call system **using pedestrian buttons**, an automatic cyclic activation subsystem is implemented at the intersection. Its purpose is to ensure a guaranteed launch of designated pedestrian phases in every time window available to them, regardless of the presence of requests from pedestrians.
This functionality is intended for periods of predicted high pedestrian traffic intensity (e.g., rush hours) or for forced control by dispatcher command. The subsystem generates an internal system activation request, which is processed by the general phase control logic on par with requests coming from physical buttons at the crossings.
**7.2. Operating modes**
The subsystem functions in two independent modes that determine the conditions for generating an automatic call request.
**7.2.1. Scheduled activation mode**
- **Purpose:** Automatic control of pedestrian flows during periods of consistently high load that repeat daily.
- **Operating principle:** For each of the four pedestrian phases (f1p, f2p, f3p, f4p), one or several time ranges during the day (start time and end time) can be set.
- **Trigger logic:** If the current system time falls within the range defined for a specific pedestrian phase, the system automatically and continuously generates an activation request for it. This leads to the corresponding pedestrian phase being launched at every favorable moment of the main phase cycle.
**7.2.2. Forced (dispatcher) activation mode**
- **Purpose:** Operational control of pedestrian flows by direct command of a responsible person (dispatcher) or as a result of triggering external traffic analytics systems.
- **Operating principle:** For each of the four pedestrian phases, there is an option for **forced activation via the dispatcher interface**.
- **Trigger logic:** When the forced control mode is activated for a specific pedestrian phase, the system automatically and continuously generates an activation request for it, ignoring the daily schedule.
**7.3. Priority and request processing logic**
- **Priority of automatic modes:** The **forced (dispatcher) activation mode** has unconditional priority over the **scheduled activation mode**. If a dispatcher command is active, the schedule settings for this phase are ignored.
- **Request processing logic:** The system works on the principle of logical "OR". A request to activate a pedestrian phase is considered active and queued for execution if it comes from **at least one** of three independent sources:
1.  **Request from a pedestrian:** Physical press of a button at the crossing.
2.  **Request from the system (by schedule):** Current time matches the time range set in the configuration.
3.  **Request from the system (by dispatcher command):** Forced control mode is active.
- **Interaction:** All three request sources work in parallel. The controller records the presence of an active request without giving priority to one source over another at the time of processing. For example, if a request is already active from the schedule, pressing the button by a pedestrian will not change the logic, but will only confirm the existing request.

****
**Chapter 8. Adaptive phase cycle control**
**8.1. Concept and purpose**
The traffic control system includes a complex adaptive control subsystem. The main purpose of the subsystem is to optimize the phase cycle in real time based on data regarding the actual presence and density of traffic flows.
Adaptive control allows dynamically changing cycle parameters to achieve the following goals:
- **Dynamic change of phase sequence:** Skipping phases for which there is no demand (no vehicles).
- **Dynamic change of phase duration:** Lengthening or shortening the green signal time depending on the direction load.
- **Increasing intersection throughput.**
- **Reducing unjustified delays for all traffic participants.**
**Key decision-making moment:**
The decision to adapt the cycle is made at a strictly defined moment: during the transition of the current active transport phase from the "green" state to the "yellow" state. It is in this time interval that data is analyzed and a decision is made regarding the parameters of the next phase.
**8.2. Data sources**
To make decisions regarding phase cycle adaptation, the system uses data coming from two independent types of sensor subsystems.
**8.2.1. Inductive loop detectors**
- **Operating principle:** Detectors are inductive loops installed under the road surface on each of the 10 exit lanes.
- **Data type:** Provide binary information (TRUE/FALSE) about the presence or absence of a vehicle directly in the detection zone.
- **Purpose in the system:** This data is the basis for making **tactical decisions**, such as skipping a phase in the absence of transport.
**8.2.2. Video analytics system**
- **Operating principle:** A complex of cameras that provides continuous monitoring of queues on all approaches to the intersection.
- **Data type:** Provides quantitative data on traffic density, which are interpreted as:
- **Queue "weight"** for each individual lane.
- **Total traffic "weight"** for the entire intersection.
- **Purpose in the system:** This data is used to make **strategic decisions**, such as extending the green signal duration for the most loaded directions.
**8.2.3. Mechanism for calculating queue "weight" (CurrentPhaseWeight)**
For the correct operation of adaptive control algorithms, the video analytics system does not just count the number of vehicles, but determines the **queue "weight"**. This parameter reflects the total impact of vehicles on throughput and is calculated based on Passenger Car Unit (PCU) equivalence coefficients.
The calculation process consists of three stages:
**8.2.3.1. Detection and classification:**
The system identifies each vehicle in the queue counting zone in real time and assigns it one of the following classes.
**8.2.3.2. PCU coefficient assignment:**
Each class corresponds to a normative "weight" coefficient reflecting its impact on traffic:
- **"Motorcycle" class (motocykl)**
- **PCU coefficient:** 0.5
- **"Passenger car" class (samochód osobowy)**
- **PCU coefficient:** 1.0 (base unit)
- **"Truck/Bus" class (samochód ciężarowy, autobus, ciągnik rolniczy, pojazd wolnobieżny)**
- **PCU coefficient:** 2.0
- **"Articulated bus/Semi-trailer truck" class (autobus przegubowy, ciągnik siodłowy z naczepą)**
- **PCU coefficient:** 3.0
- **"Road train" class (samochód ciężarowy z przyczepą, ciągnik rolniczy z przyczepą)**
- **PCU coefficient:** 4.0
**Summation:**
The total queue "weight" for a transport phase (CurrentPhaseWeight) is calculated as the sum of PCU coefficients of all vehicles located on all lanes belonging to a given phase.
**8.3. Adaptive control algorithms**
Adaptive control is implemented as a sequential decision-making system consisting of several analysis levels.
**8.3.1. Level 1: Tactical decision on phase skipping (Phase Skipping)**
- **Task:** Avoid activating transport phases on lanes with no vehicles to increase cycle efficiency, while strictly respecting the priority of waiting pedestrians.
- **Data source:**
  - Inductive loop detectors.
  - Pedestrian push buttons.
- **Algorithm:**
1. At the end of the currently active phase (for example, F1), the system analyzes inductive detector data for the lanes of the next scheduled phase (in this example — F2), and also checks for the presence of active requests from pedestrian crossings whose activation is synchronized with this phase.
2. **If no vehicles are present in all lanes belonging to phase F2, AND there is no active request to activate pedestrian crossings synchronized with phase F2**, the system checks the state of the detectors for the phase following it (F3).
   - **If there is transport in the lanes of phase F3:** The system decides to skip phase F2 and immediately activate phase F3.
   - **If there is also no transport in the lanes of phase F3:** The system decides not to skip phase F2 and activates it according to the standard cycle. This prevents cascading skipping of several consecutive phases and unpredictable behavior at an empty intersection.
3. **If a vehicle is present in at least one of the lanes of phase F2, OR if at least one pedestrian is waiting for a crossing tied to phase F2**, skipping is not considered, and the system moves to subsequent levels of analysis.
   - **Pedestrian Priority:** The presence of a pedestrian waiting for a green light has absolute priority and strictly overrides the decision to skip an empty transport phase. This ensures that pedestrians are never left stranded at the crossing.
   - **Limitation:** The system can skip no more than one phase per cycle step.

**8.3.2. Level 2: Data validation for strategic analysis**
- **Task:** Verify the reliability of data received from the video analytics system before using it to change phase durations. This is necessary to avoid erroneous decisions caused, for example, by camera contamination or technical malfunction.
- **Data source:** Video analytics system.
- **Algorithm (double check):**
1.  **External check (Self-Test):** The system waits to receive a normal operation confirmation signal (Data_Is_Valid) from the video analytics system itself. This signal confirms that the cameras are functioning, not contaminated, and not blocked.
2.  **INTERNAL check (REFERENCE Object Calibration):** The system compares the obtained "weight" OF several static REFERENCE objects (FOR example, poles, building elements) in the cameras' ' field OF view with their REFERENCE values stored in the controller configuration.
- **Decision:** Data from the video system is considered **reliable** and passed to the next analysis level only if **both checks (external and internal) are successfully passed**. Otherwise, the data is ignored, and the system operates on standard or minimum timings for the current phase without applying strategic adaptation.
**8.3.3. Level 3: Phase duration determination algorithm (Decision Matrix)**
After successful data validation, the system moves to strategic analysis to determine the optimal green signal duration for the next phase. The algorithm consists of two independent mechanisms: phase extension based on congestion analysis and early phase termination due to lack of demand.
**Architectural principle: Flexible time control via fractional coefficients**
To ensure maximum flexibility and ease of further system setup, the phase extension algorithm is implemented not through fixed time values (for example, 30, 40, 50 seconds), but through a **mechanism of fractional coefficients**.
**Operating principle:**
The system operates with two key parameters:
1.  **Base green signal time (BaseGreenTime):** This is a configuration parameter determining the standard green signal duration for all phases. In the current configuration, it is **30 seconds**. A constraint of an allowable minimum multiple of 5 seconds is set for establishing/changing this parameter.
2.  **Time extension coefficient (TimeExtensionCoefficient):** This is a fractional value (e.g., 1, 4/3, 5/3) selected by the algorithm based on road situation analysis. This coefficient will be adaptively available for change in the system only if the final calculation result yields an integer value (description below). Entering and saving coefficient values that do not result in an integer time value in seconds will not be available in the system.
The final green signal duration is calculated using a simple formula:
FinalGreenTime = BaseGreenTime * TimeExtensionCoefficient
**Advantages and implementation:**
- **Guarantee of integer values:**
- Fractional coefficients are selected so that when multiplied by a base time that is a multiple of 10 or 5, the result is always an integer. This eliminates the appearance of "fractional" time values in the traffic light operating cycle.
- **Example with BaseGreenTime = 30 seconds:**
- 30 * 1 = 30 seconds
- 30 * (4/3) = 40 seconds
- 30 * (5/3) = 50 seconds
- **Adaptability to future changes:**
- THIS approach allows FOR easy adaptation OF the entire system's ' operation BY changing just one parameter --- BaseGreenTime. FOR example, IF in the future a decision is made TO change the base TIME TO **35 seconds** (a value that is a multiple OF 5), the system will automatically recalculate all prolongation levels, preserving the logic AND generating integer results (with rounding IF necessary, although fractions can be chosen TO avoid THIS).
- **Example with BaseGreenTime = 35 seconds and new fractions (e.g., 8/7, 9/7):**
- 35 * (8/7) = 40 seconds
- 35 * (9/7) = 45 seconds
- **Centralized logic control:**
- Instead of "hard-coding" the values 30, 40, 50 in different parts of the code, the time control logic is centralized in one place. This significantly simplifies system maintenance and modification.
Thus, using fractional coefficients is a thoughtful architectural solution that provides both flexibility and stability, as well as predictability in calculating the time parameters of the adaptive cycle.
**8.3.3.1. Increasing the duration of the next phase (Phase Extension)**
If the data from the video analytics system is deemed reliable, the system makes a decision on the need to increase the duration of the green signal for the next phase. This decision is made based on a comprehensive two-level analysis that answers two key questions: "Is there a traffic jam on the phase?" and "Is this traffic jam exceptional compared to other directions?".
**Step 1: Calculation of load factors**
For each phase being analyzed, the system calculates two indicators characterizing its load:
1.  **Local load ratio (LocalLoadRatio) - primary analysis and "Gate":**
- **Purpose:** To detect if there is a traffic jam in a given direction, regardless of the situation on the rest of the intersection. It shows how much the current load on the phase exceeds its own norm. At this stage, the system answers the first key question: "Is there an objective problem in this direction that exceeds the norm?". LocalLoadRatio acts as a primary filter.
- **Formula:** LocalLoadRatio = CurrentPhaseWeight / NormPhaseWeight
- CurrentPhaseWeight --- current queue "weight" of the phase (weight on the lanes of this phase (data from video analytics)).
- NormPhaseWeight --- normative queue "weight" value for this phase, stored in the configuration.
- **Action:** The LocalLoadRatio coefficient is calculated.
- **Decision:**
- **IF LocalLoadRatio < 1.3:** There is no local traffic jam. There is no need for prolongation.
- **Coefficient:** 1.
- **Algorithm finishes its work.** No further calculations are performed.
- **IF LocalLoadRatio >= 1.3:** A significant local traffic jam is recorded.
- **Action:** The system proceeds to Step 2 to check the priority of this problem.
2.  **Global load ratio (GlobalLoadRatio) - priority confirmation and "Veto":**
- **Purpose:** This step is performed **only if** a significant local traffic jam was detected in Step 1. GlobalLoadRatio acts as a confirming factor or as a "veto" mechanism. It helps understand whether the traffic jam in a given phase is abnormal and a priority for relief, or if it is part of a general collapse on the entire intersection. Its task is to confirm that the local traffic jam for the given phase is unique (exceptional), and not part of the overall intersection overload.
- **Formula:** GlobalLoadRatio = (CurrentPhaseWeight / TotalCurrentWeight) / (NormPhaseWeight / NormTotalWeight)
- CurrentPhaseWeight --- current queue "weight" of the phase (weight on the lanes of this phase (data from video analytics)).
- NormPhaseWeight --- normative queue "weight" value for this phase, stored in the configuration.
- TotalCurrentWeight --- total current traffic "weight" for the entire intersection.
- NormTotalWeight --- total normative traffic "weight" for the entire intersection.
- **Action:** The GlobalLoadRatio coefficient is calculated.
- **Decision:**
- **IF GlobalLoadRatio < 1.3:** The traffic jam is not unique. This indicates a uniform overload of the entire intersection. Prolonging one phase will harm the others.
- **Decision:** **Apply "Veto"**.
- **Coefficient:** 1.
- **Algorithm finishes its work.**
- **IF GlobalLoadRatio >= 1.3:** The uniqueness of the local traffic jam is confirmed.
> **Action:** The system proceeds to Step 3 to determine the exact coefficient.
**Step 2: Decision making based on priority matrix**
The system decides on the green signal duration by analyzing how much the calculated coefficients exceed the set threshold values.
- **Threshold values:**
- THRESHOLD_EXTEND = 1.3 (threshold for "significant" excess).
- THRESHOLD_MAX = 1.8 (threshold for "critical" excess).
- **Decision matrix:**
- **Condition for maximum prolongation (up to 50 seconds):**
- **Logic:** IF (LocalLoadRatio >= THRESHOLD_MAX) AND (GlobalLoadRatio >= THRESHOLD_MAX)
- **Decision:** Set maximum green signal time (50 seconds).
- **Justification:** Highest priority is given to the direction which is simultaneously both locally and globally critically overloaded.
- **Condition for extended prolongation (up to 40 seconds):**
- **Logic:** IF (LocalLoadRatio >= THRESHOLD_EXTEND) AND (GlobalLoadRatio >= THRESHOLD_EXTEND)
- **Decision:** Set extended green signal time (40 seconds).
- **Justification:** The phase requires additional time because it is significantly overloaded by both indicators, but at least one of them has not reached the critical level.
- **Condition for standard duration (30 seconds):**
- **Logic:** In all other cases.
- **Decision:** Set standard green signal time (30 seconds).
- **Justification:** The overload is either absent or is not a priority against the background of the overall situation at the intersection (for example, there is a local traffic jam, but its share in the total traffic is not abnormal, which indicates a general overload of the intersection).
**Matrix for determining the TimeExtensionCoefficient**
In this final step, the system, having confirmation of priority from Step 2, determines the exact coefficient based on the values of **both** coefficients according to the following matrix.
+------------------+------------------------------+------------------------------+-------------------------------+
| **LocalLoadRatio | **GlobalLoadRatio < 1.3 **   | **GlobalLoadRatio 1.3-1.79** | **GlobalLoadRatio ≥ 1.8 **    |
| **               |                              |                              |                               |
|                  | **(General traffic jam)**    | **(Priority traffic jam)**   | **(Critically priority        |
|                  |                              |                              | traffic jam)**                |
+:=================+:=============================+:=============================+:==============================+
| **< 1.3**        | **1** (Calculation stopped   | **1** (Calculation stopped   | **1** (Calculation stopped    |
|                  | at Step 1)                   | at Step 1)                   | at Step 1)                    |
+------------------+------------------------------+------------------------------+-------------------------------+
| **1.3 -- 1.79**  | **1** ("Veto" from Step 2)   | **4/3**                      | **4/3**                       |
+------------------+------------------------------+------------------------------+-------------------------------+
| **≥ 1.8**        | **1** ("Veto" from Step 2)   | **4/3**                      | **5/3**                       |
+------------------+------------------------------+------------------------------+-------------------------------+
**Matrix logic details:**
- **Case (Local 1.3-1.79, Global ≥ 1.3): Coefficient 4/3.**
- **Justification:** The local traffic jam is significant, and its priority is confirmed. A coefficient of 4/3 is sufficient to handle it. Even if GlobalLoadRatio is critical (≥ 1.8), it only further confirms the uniqueness, but does not change the time need, which is determined by the local load.
- **Case (Local ≥ 1.8, Global 1.3-1.79): Coefficient 4/3.**
- **Justification ("Partial limitation"):** The local traffic jam is critical (LocalLoadRatio ≥ 1.8), but the global situation, while priority, is not critical (GlobalLoadRatio 1.3-1.79). The system interprets this as a signal that although there is a serious problem on this phase, the overall situation at the intersection is also tense. Granting the maximum time (5/3) may be excessive and create problems for other phases, which may also have a high load. Therefore, the coefficient is deliberately limited to 4/3.
- **Case (Local ≥ 1.8, Global ≥ 1.8): Coefficient 5/3.**
- **Justification:** This is the only scenario where both the local problem and its global uniqueness are critical. The system gives maximum priority and applies a 5/3 coefficient for the fastest relief of the direction.

**8.3.3.2. Shortening the duration OF the current active phase (Green-Termination)**
In addition to the phase extension mechanism, the system is equipped with the reverse process — early termination of the green signal. This algorithm, known in traffic control practice as "Green-Termination" or "Gap-Out", is a key tool for dynamic optimization. Its purpose is to identify the moment when the serviced traffic flow is exhausted, and to return unused time to the overall cycle to pass to other waiting directions.
**Purpose and operating logic**
The early termination mechanism allows the system not to hold the green signal for a direction where there is no movement, if there is a confirmed demand on other lanes. The decision on early termination is made only if **all four** following conditions are met simultaneously:
**Condition 1: Completion of the minimum guaranteed time (MinGreenTime)**
• Description: The system cannot interrupt the green signal until its minimum guaranteed operating time has elapsed.
• Parameter: MinGreenTime.
• Justification: This parameter functions as a safeguard ensuring safety and stability:
o Safety: Guarantees that a driver who started moving at the beginning of the green phase will have enough time to safely cross the intersection.
o Stability: Prevents excessively frequent and chaotic signal switching, which could disorient drivers.
**Condition 2: Traffic flow exhaustion (Gap-Out)**
• Description: This condition is considered fulfilled if the inductive loop detectors record the absence of vehicles on all lanes belonging to the current active phase during a continuous, configurable time interval.
• Parameter: "Gap Timer".
• Justification: This timer is critical. It guarantees that the system reacts not to a random gap between two cars in a dense flow, but to a stable pause, which indicates that the main group ("platoon") of vehicles has already passed the intersection.
**Condition 3: Presence of confirmed service demand (Demand)**
• Description: Early termination of the phase makes sense only when there are other waiting traffic participants. This condition is considered fulfilled if at least one of the following requests is recorded:
o Existing request from pedestrians: The system has recorded an active, pending call on at least one of the pedestrian crossings.
o Existing demand from transport: Inductive detectors have recorded the presence of vehicles on lanes belonging to other (currently inactive) transport phases.
**Condition 4: Absence of active dependent pedestrian phases**
• Description: The system cannot terminate the current transport phase early if an associated, synchronous pedestrian phase is still active (Green or Blinking Green).
• Justification: Safety requirement. Terminating the transport phase would lead to an overall intersection phase transition, which could interrupt the pedestrian crossing time and put pedestrians in danger.
**Decision-making algorithm**
The system continuously monitors the fulfillment of conditions during the active green transport phase:
1. Step 1 (MinGreenTime check): Has the minimum time set in the system elapsed since the beginning of the green transport phase (e.g., 15 seconds)?
- No: Continue the green phase.
- Yes: Proceed to Step 2.
2. Step 2 (Gap-Out check): Is the absence of vehicles recorded on all lanes of the current phase during the time set in the system (e.g., the last 3 seconds)?
- No: Continue the green phase.
- Yes: Proceed to Step 3.
3. Step 3 (Demand check): Is there an active request from pedestrians OR confirmed demand from transport in other directions?
- No: Continue the green phase until its calculated time ends or until these conditions are met. This ensures smooth and predictable operation at a lightly loaded intersection.
- Yes: Proceed to Step 4.
4. Step 4 (Dependent Pedestrian Phase check): Is at least one pedestrian phase bound to the current transport phase active?
- Yes: Continue the green transport phase (wait for the pedestrian crossing to finish).
- No: MAKE A DECISION ON EARLY TERMINATION. Immediately switch the green signal to yellow, ending the current phase and accelerating the transition to servicing the next direction.

**8.3.4. Special scenarios for activating adaptive phases**
The standard logic for activating adaptive phases (F2_3 and F4_1) is closely related to their "starting" main phases (F2 and F4, respectively). However, within a fully adaptive cycle, a situation is possible when the main phase is skipped due to lack of demand (Phase Skipping). This creates a problem: if, for example, phase F4 is skipped, then the adaptive phase F4-1 parallel to it will also not be activated according to standard logic, even if there is transport on its lane.
To solve this problem and increase system efficiency, a **"second chance" mechanism for activation** of adaptive phases has been developed.
**Purpose of the mechanism**
Ensure servicing of right-turn adaptive lanes even if their main "starting" diagonal phase was skipped by the Phase Skipping algorithm.
**Operating principle**
The adaptive phase is given the opportunity to be activated synchronously with the main phase to which it is **prolonged** under standard conditions.
**Detailed algorithm for adaptive phase F4-1 (lane No. 1):**
1.  **Prerequisite:** The decision-making system at Level 1 (Phase Skipping) determined that there is no transport on the lanes of main phase **F4** (No. 8 and No. 10) and made a decision to skip it.
2.  **Check moment:** At the time of the planned launch of the next main phase in the cycle, **F1**.
3.  **"Second chance" activation conditions:** The system simultaneously checks two conditions:
- **Presence of demand on the adaptive phase:** The inductive loop on lane **No. 1** records the presence of a vehicle.
- **Absence of conflict with pedestrians:** The system checks that there is no active or pending activation request for pedestrian phase **f4p** (crossing No. 4p).
4.  **Decision:**
- **If both conditions are met:** Transport phase **F4-1 is activated** and works synchronously and in parallel with main phase **F1**.
- **If at least one condition is not met:** Phase F4-1 remains inactive during the entire operating cycle of phase F1.
**Detailed algorithm for adaptive phase F2-3 (lane No. 6):**
1.  **Prerequisite:** The system made a decision to skip main phase **F2** due to the absence of transport on its lanes (No. 3 and No. 5).
2.  **Check moment:** At the time of the planned launch of the next main phase in the cycle, **F3**.
3.  **"Second chance" activation conditions:** The system simultaneously checks two conditions:
- **Presence of demand on the adaptive phase:** The inductive loop on lane **No. 6** records the presence of a vehicle.
- **Absence of conflict with pedestrians:** The system checks that there is no active or pending activation request for pedestrian phase **f1p** (crossing No. 1p).
4.  **Decision:**
- **If both conditions are met:** Transport phase **F2-3 is activated** and works synchronously and in parallel with main phase **F3**.
- **If at least one condition is not met:** Phase F2-3 remains inactive.
**Conclusion**
This mechanism is an important element that increases the overall efficiency and flexibility of the control system. It guarantees that right-turn flows on adaptive lanes will be serviced with minimal delay, even with dynamic changes in the sequence of main phases, which is an integral part of the operation of intelligent transport systems.
**8.4. Subsystem integration: from a set of algorithms to a coherent system**
Previous sections described the operation of individual adaptive control algorithms. However, the true efficiency and reliability of the system is determined not by their isolated operation, but by the synergy arising from their deep integration. This chapter describes the key protocols of inter-module interaction and data dependencies that turn a set of independent functions into a single, cohesive organism capable of making complex decisions.
**8.4.1. Interaction between Phase Skipping and adaptive phase activation**
- **Interaction description:** This integration is a classic example of event-driven logic in real time. The decision made by the phase skipping algorithm is not an end point, but serves as a **trigger event** for other parts of the system.
- **Technical implementation:**
1.  **Event:** The Phase Skipping algorithm (Module A) analyzes data from inductive loops and makes a decision: "Skip main phase F4". This event generates an internal system flag (e.g., F4_Skipped_Event = TRUE).
2.  **Reaction:** The adaptive phase control module (Module B) continuously monitors this flag. Upon receiving the signal to skip F4, it understands that the standard launch mechanism for phase F4-1 will not work.
3.  **Activation of alternative logic:** Instead of the standard scenario, Module B activates the "second chance" logic (described in 8.3.4). It begins to check the conditions for launching F4-1 in parallel with the next main phase F1.
- **Architectural value:** Without this connection, a logical error would occur: the system, trying to be efficient (skipping an empty phase), would create an unjustified delay for drivers in the adaptive lane. This integration provides **fault tolerance of the adaptive logic**, ensuring that optimization in one place does not lead to performance degradation in another.
**8.4.2. Integration with the pedestrian crossing subsystem: the dual role of the signal**
The state of pedestrian phases is one of the highest priorities in the system. Therefore, the signal of a request for a pedestrian crossing performs a dual, critical function, acting simultaneously as a blocking and as an initiating factor for various algorithms.
1.  **Pedestrian request as a BLOCKING FACTOR (Veto Power):**
- **Scenario:** The prolongation algorithm for adaptive phase F4-1 is ready to continue its operation in parallel with F1.
- **Integration process:** Before granting permission for prolongation, the adaptive phase control module is obliged to send a request to the state of the pedestrian subsystem and check for a request for phase **f4p**.
- **Result:** If a request for f4p exists, it acts as a **hardware veto**. Prolongation is unconditionally canceled.
- **Architectural value:** This integration is a **realization of the principle of priority of safety over efficiency**. The system preventively eliminates a potential "transport-pedestrian" conflict at the hardware level, not relying solely on driver compliance with traffic rules.
2.  **Pedestrian request as an INITIATING FACTOR (Demand Trigger):**
- **Scenario:** The Green-Termination algorithm analyzes whether the current transport phase can be terminated early.
- **Integration process:** One of the key conditions for early termination is the presence of Demand. The Green-Termination module checks the state of all four pedestrian phases.
- **Result:** The presence of at least one active request from a pedestrian is a sufficient basis to consider the Demand condition fulfilled.
- **Architectural value:** This integration makes the system more **human-centric and efficient**. It allows not forcing the pedestrian to wait for the complete end of the transport phase if the flow on it has already exhausted, thereby reducing the total waiting time for the most vulnerable traffic participants.
**8.4.3. Integration with higher-level systems (SCADA/ITS)**
The local intersection controller does not work in a vacuum. It is a source of valuable data for monitoring and dispatching systems.
- **Interaction description:** All key data and decisions generated by the adaptation subsystem must be broadcast in a standardized format to higher-level systems.
- **List of data to broadcast:**
- **Input data:** States of inductive loops, raw and processed data from the video analytics system (number of vehicles, calculated queue "weights").
- **Intermediate calculations:** Calculated LocalLoadRatio and GlobalLoadRatio coefficients.
- **Decisions made:** Facts of phase skipping, facts of applying extension coefficients (e.g., "Phase F1 extended with coefficient 4/3"), facts of early phase termination.
- **Architectural value:** THIS integration provides **transparency, manageability, AND the possibility OF further optimization** OF the system. BY analyzing THIS data, transport engineers can verify the correctness OF the algorithms' ' operation, detect anomalies, AND over TIME fine-tune configuration parameters (e.g., NormPhaseWeight) TO adapt the system TO long-term changes in the traffic structure.
> **Technical description of the dynamic traffic flow simulation model**
>
> **1. General concept**
The system implements a discrete-event traffic flow model based on accounting for each individual vehicle as a unique object.
Each vehicle is characterized by two key parameters:
1.  **Quantitative unit:** Accounted for as one object in the queue (INT type).
2.  **Transport weight (PCU):** A fixed coefficient determining the vehicle type and its impact on throughput.
**Vehicle classification**
Vehicle types are grouped by transport weight coefficients (Passenger Car Unit --- PCU), which reflect their dimensions and dynamic characteristics (acceleration, braking).
> **List of vehicle types and their coefficients:**
- **0.5:** Motorcycle.
- **1.0:** Passenger car (base unit).
- **2.0:** Truck (Solo) / Bus.
- **3.0:** Semi-trailer truck / Articulated bus.
- **4.0:** Road train (Truck with trailer).
**Simulation parameters**
To ensure realism, the simulation takes into account the following physical and time characteristics:
- Average length of each vehicle type.
- Average distance between vehicles in a stationary state (in queue before a traffic light).
- Average distance between vehicles in a dynamic flow (upon entering the video detection zone).
- Average speed of the incoming flow (upon entering the video detection zone).
- Stop line crossing time for the base unit (1.0 PCU).
- Estimated departure time for each vehicle type (taking into account dimensions and acceleration inertia).
> **2. Simulator operation logic (for one lane)**
The simulation process is divided into three independent, asynchronous processes:
1.  **Arrival (Entry):** Simulation of arrival video detection.
2.  **Departure (Exit):** Simulation of departure video detection.
3.  **Inductive detection:** Simulation of vehicle presence on the lane.
**Process 1: Vehicle arrival logic (Entry into the video detection zone)**
This process works cyclically and is controlled by a single arrival interval timer.
> **Stage 1.1: Arrival event generation**
At the beginning of the cycle, a random number generator determines the presence or absence of a new vehicle based on a given probability (incoming flow density).
Depending on the result, one of two logic branches is executed:
> **Branch A (No vehicle):**
- **Action:** Generation of a time pause (gap in the flow).
- **Mechanism:** A random number generator is launched, determining the pause duration in a specified LREAL value range with a multiple of 0.001 (e.g., 0.000 ... 4.999 s).
- **Timer:** The obtained value is converted to a time format (LREAL_TO_TIME) and set as the preset time (PT) of the cycle timer.
- **Result:** The simulator waits for the pause to complete before the next generation attempt.
> **Branch B (Vehicle present):**
- **Step 1: Checking lane capacity.**
- The current total queue weight is compared with the maximum allowable weight (taking into account the lane length or the video detection zone range).
- If the limit is reached or exceeded: Generation is canceled, the cycle ends.
- If the limit is not reached: Proceed to Step 2.
- **Step 2: Determining the vehicle type.**
- A random number generator is launched (LREAL 0...100 with a multiple of 1.0).
- Using a cumulative check method, the vehicle type is determined according to a given probability distribution.
- **Step 3: Vehicle registration.**
- The weight coefficient (PCU) of the determined vehicle is recorded in the first free element of the queue array (FIFO).
- The array filling index is incremented by one.
- **Step 4: Setting the time interval.**
- The normative entry time for the given vehicle type is read from the global configuration (GVL).
- This value is set as the preset time (PT) of the cycle timer.
- **Result:** The simulator waits for the time necessary for the physical entry of this vehicle into the detection zone before the next generation.
> **Process 2: Vehicle departure logic (Exit from the intersection)**
This process is implemented as a **State Machine** that operates independently of the arrival process. It simulates queue unloading.
> **State 1: IDLE**
- **Transition condition:** Active "Green light" signal (TRUE) **AND** presence of a vehicle in the queue (array index > 0).
- **Action:**
1.  The type of the first vehicle in the queue is read (element of ARRAY [1..25] with index 1).
2.  The normative departure time for this vehicle type is determined from the global configuration.
3.  The departure timer is reset (IN := FALSE).
4.  Transition to the **DEPARTING** state.
> **State 2: DEPARTING**
- **Action:** The departure timer is started (IN := TRUE) with the determined time (PT).
- **Feature:** In this state, the traffic light signal is ignored. This simulates a situation where a vehicle has already crossed the stop line on a green light and is completing the maneuver, even if the signal has changed to yellow or red.
- **Completion condition:** Timer trigger (Q = TRUE).
- **Action upon completion:**
1.  **Departure detection:** The first element is removed from the array (FIFO queue shift).
2.  **Statistics update:** The vehicle count index and the total queue weight are decreased.
3.  Transition to the **IDLE** state.
> **Process 3: Inductive vehicle detection logic**
This process works continuously in each PLC cycle and determines the physical presence of a vehicle over the inductive loop before the intersection.
> **Algorithm:**
- A check of the vehicle count index (array filling) is performed.
- **If index > 0:** The vehicle presence variable over the inductive loop is set to TRUE.
- **If index = 0:** The vehicle presence variable over the inductive loop is set to FALSE.
> **3. Process interaction**
- **Asynchrony:** The arrival and departure processes run in parallel. This allows correctly simulating the situation when new cars arrive at the tail of the queue while the first cars leave the stop line.
- **Shared resource:** Both processes operate on a single data array (vehicle queue), ensuring model integrity.
- **Continuity:** The inductive detection process is continuous and instantly reacts to changes in the queue.
This model provides highly realistic simulation, taking into account dynamic transport dimensions, acceleration inertia, and the stochastic nature of traffic.