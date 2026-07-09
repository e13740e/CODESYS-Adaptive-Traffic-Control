**Document: Naming Convention for CoDeSys ST**
Version 2.1
Modification Date: 07.05.2026

**Purpose:** This document establishes unified naming rules for all software project elements (variables, data types, POUs).
**Goal:** Improving readability, reliability, and facilitating the debugging process and subsequent code support.
**1. Philosophy and Main Principles**
1.  **Clarity:** The name must clearly reflect the purpose of the element.
2.  **Consistency:** The same naming style must be applied throughout the project without exceptions.
3.  **Information Density:** Prefixes are used to encode key technical information about the variable (scope, data type), which allows understanding its essence without going to the declaration section.
4.  **Hierarchy of prefixes:** Prefixes are built in a strict hierarchy from left to right, from general to specific. Each logical block of the prefix is separated by the '_' character.
**General formula:**
[Scope][Container Type][Base Data Type][VariableName]
- **Scope:** [g] (global), [c] (constant). Always comes first.
- **Container Type (Container):** [a] (array), [st] (structure). Comes after the scope.
- **Base Data Type:** [x], [i], [lr], [e], [fb], etc. Always comes last in the prefix.
**2. Prefix Tables**
**Table 2.1: Base prefixes for variables and instances**
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| **Type / Purpose**       | **Prefix**         | **Example**          | **Comment**                                         |
+==========================+====================+======================+=====================================================+
| **Simple data types**                                                                                                      |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| BOOL                     | x                  | xEmergencyMode       | Logical value -- STATE (FLAG)                       |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| BOOL                     | xi                 | xiEmergencyStart     | Logical value -- IMPULSE (TRIGGER)                  |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| **Bit/Word Types**                                                                                                         |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| BYTE                     | by                 | byStatusRegister     | 8-bit word, often for status or bit fields          |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| WORD                     | w                  | wInputModuleStatus   | 16-bit word, similar to BYTE but wider              |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| DWORD                    | dw                 | dwRtcResultCode      | 32-bit word; system codes, IP addresses             |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| LWORD                    | lw                 | lwSystemFlags64      | 64-bit word for large bit masks                     |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| **Integer Types**                                                                                                          |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| SINT                     | si                 | siTemperatureOffset  | Signed integer, 8-bit (-128..127)                   |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| USINT                    | usi                | usiSmallCounter      | Unsigned integer, 8-bit (0..255)                    |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| INT                      | i                  | iLaneCounter         | Signed integer, 16-bit                              |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| UINT                     | ui                 | uiPositiveValue      | Unsigned integer, 16-bit                            |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| DINT                     | di                 | diLargeCounter       | Signed integer, 32-bit                              |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| UDINT                    | udi                | udiElapsedTimeMs     | Unsigned integer, 32-bit                            |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| LINT                     | li                 | liHighResolutionTime | Signed integer, 64-bit                              |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| ULINT                    | uli                | uliVeryLargeCounter  | Unsigned integer, 64-bit                            |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| **Floating-Point Types**                                                                                                   |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| REAL                     | r                  | rPressureValue       | Floating-point number, single precision, 32-bit     |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| LREAL                    | lr                 | lrQueueWeight        | Floating-point number, double precision, 64-bit     |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| **String Types**                                                                                                           |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| STRING                   | s                  | sLogMessage          | String of single-byte characters of variable length |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| WSTRING                  | ws                 | wsUnicodeLabel       | String of double-byte characters (for Unicode)      |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| **Time and Date Types**                                                                                                    |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| TIME                     | t                  | tGreenInterval       | Time duration, 32-bit                               |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| LTIME                    | lt                 | ltHighPrecisionDelay | High precision time duration, 64-bit (nanoseconds)  |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| TIME_OF_DAY (TOD)        | tod                | todCurrentTime       | Time of day (without date), 32-bit                  |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| LTIME_OF_DAY (LTOD)      | ltod               | ltodPreciseEventTime | High precision time of day, 64-bit                  |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| DATE_AND_TIME (DT)       | dt                 | dtEventTimestamp     | Date and time, 32-bit                               |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| LDATE_AND_TIME (LDT)     | ldt                | ldtLogEntryTime      | High precision date and time, 64-bit                |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| DATE                     | d                  | dServiceDate         | Calendar date (without time)                        |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| LDATE                    | ld                 | ldFutureServiceDate  | Calendar date, extended range                       |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| **Pointer Types**        |                    |                      |                                                     |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| POINTER                  | p                  | pFileHandle          | Pointer to a memory address                         |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| REFERENCE                | ref                | refstDataObject      | Reference to another variable                       |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| **User Data Types (DUT)**|                                                                                                 |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| ENUM                     | e                  | eMainState           | Enumeration variable                                |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| STRUCT                   | st                 | stCurrentTimings     | Structure variable                                  |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| **Object Instances**     |                    |                      |                                                     |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| FUNCTION_BLOCK           | fb                 | fbController         | Instance of a functional block                      |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| R_TRIG                   | rtr                | rtrStartPulse        | Instance of a **rising** edge trigger (0→1)         |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| F_TRIG                   | ftr                | ftrStartPulse        | Instance of a **falling** edge trigger (1→0)        |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| TON                      | ton                | tonYellowPhase       | Instance of a timer                                 |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| TOF                      | tof                | tofYellowPhase       | Instance of a timer                                 |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| TP                       | tp                 | tpYellowPhase        | Instance of a timer                                 |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
| INTERFACE                | itf                | itfDevice            | Instance of an interface                            |
+--------------------------+--------------------+----------------------+-----------------------------------------------------+
**Table 2.2: Prefixes for POU interfaces (Inputs/Outputs)**
+---------------------+-------------+-------------+---------------------------------------------------------------------------------------------------+
| **Interface type**  | **Prefix**  | **Example** | **Comment**                                                                                        
+=====================+=============+=============+===================================================================================================+
| VAR (in FB/PRG body)| _           | _xName      | Member variable (state) of an object. Retains value between cycles.                               |
+---------------------+-------------+-------------+---------------------------------------------------------------------------------------------------+
| VAR_INPUT           | in          | inxName     | Input variable. The prefix is placed before the type prefix.                                      |
+---------------------+-------------+-------------+---------------------------------------------------------------------------------------------------+
| VAR_OUTPUT          | q           | qxName      | Output variable (from *Q*, standard designation for output).                                      |
+---------------------+-------------+-------------+---------------------------------------------------------------------------------------------------+
| VAR_IN_OUT          | io          | ioxName     | Input-Output variable.                                                                            |
+---------------------+-------------+-------------+---------------------------------------------------------------------------------------------------+
| VAR CONSTANT        | c           | ciMaxLanes  | Local constant.                                                                                   |
+---------------------+-------------+-------------+---------------------------------------------------------------------------------------------------+
| VAR_EXTERNAL        | ext         | extxgxName  | External variable. Reference to a global variable declared elsewhere.                             |
+---------------------+-------------+-------------+---------------------------------------------------------------------------------------------------+
| VAR_TEMP            | _temp       | _tempxName  | **Temporary variable.** Value is not retained between cycles. Used for intermediate calculations. |
+---------------------+-------------+-------------+---------------------------------------------------------------------------------------------------+
| VAR (in METHOD body)| m           | mxName      | Local (temporary) variable. Exists only during method execution.                                  |
+---------------------+-------------+-------------+---------------------------------------------------------------------------------------------------+
| **VAR_STAT**        | _stat       | mstatxName  | **Static method variable.** Retains value between calls of this specific method.                  |
|                     |             |             |                                                                                                   |
| (in METHOD body)    |             |             |                                                                                                   |
+---------------------+-------------+-------------+---------------------------------------------------------------------------------------------------+
| VAR (in body        | pr_get      | prxgetxName | Local variable inside a Get accessor.                                                             |
|                     |             |             |                                                                                                   |
| Get PROPERTY)       |             |             |                                                                                                   |
+---------------------+-------------+-------------+---------------------------------------------------------------------------------------------------+
| VAR (in body        | pr_set      | prsetxName  | Local variable inside a Set accessor.                                                             |
|                     |             |             |                                                                                                   |
| Set PROPERTY)       |             |             |                                                                                                   |
+---------------------+-------------+-------------+---------------------------------------------------------------------------------------------------+
| VAR **RETAIN**      | retain      | retainxName | **Non-volatile variable.** Retains value during a "warm" start.                                   |
+---------------------+-------------+-------------+---------------------------------------------------------------------------------------------------+
| VAR PERSISTENT      | pers        | persxName   | **Persistent variable.** Retains value during a "cold" start.                                     |
+---------------------+-------------+-------------+---------------------------------------------------------------------------------------------------+
**Table 2.3: Scope and purpose prefixes (**Prefix is always first)
+--------------------------+---------+------------------------+---------------------------------------------+
| Scope / Purpose          | Prefix  | Example                | Comment                                     |
+==========================+=========+========================+=============================================+
| Global variable          | g       | gxSystemEnabled        | Variable declared in a GVL. VAR_GLOBAL      |
+--------------------------+---------+------------------------+---------------------------------------------+
| Global constant          | gc      | gciNumberOfPhases      | Combination of g_ and c_.                   |
+--------------------------+---------+------------------------+---------------------------------------------+
| Configuration parameter  | cfg     | cfgtYellowDuration     | Setting that does not change in main logic. |
+--------------------------+---------+------------------------+---------------------------------------------+
| Global parameter         | gcfg    | gcfgtBaseGreenTime     | Global configuration parameter.             |
+--------------------------+---------+------------------------+---------------------------------------------+
| Visualization variable   | visu_   | visu_sCurrentStateName | Used exclusively for HMI/WebVisu.           |
+--------------------------+---------+------------------------+---------------------------------------------+
**Table 2.4: Combined prefixes (Examples)**
+---------------------------------+------------------+------------+------------------------+
| Combination description         | Building logic   | Prefix     | Example                |
+=================================+==================+============+========================+
| **Arrays**                      |                  |            |                        |
+---------------------------------+------------------+------------+------------------------+
| Array of BOOL                   | a + x            | ax         | axButtonsPressed       |
+---------------------------------+------------------+------------+------------------------+
| Array of STRUCT                 | a + st           | ast        | astPhaseConfigs        |
+---------------------------------+------------------+------------+------------------------+
| Array of FB instances           | a + fb           | afb        | afbTrafficLights       |
+---------------------------------+------------------+------------+------------------------+
| **Globals**                     |                  |            |                        |
+---------------------------------+------------------+------------+------------------------+
| Global BOOL                     | g + x            | gx         | gxSystemEnabled        |
+---------------------------------+------------------+------------+------------------------+
| Global STRUCT                   | g + st           | gst        | gstSystemStatus        |
+---------------------------------+------------------+------------+------------------------+
| Global array of BOOL            | g + a + x        | gax        | gaxManualForcedCall    |
+---------------------------------+------------------+------------+------------------------+
| Global array of STRUCT          | g + a + st       | gast       | gastPhaseTimings       |
+---------------------------------+------------------+------------+------------------------+
| **Constants**                   |                  |            |                        |
+---------------------------------+------------------+------------+------------------------+
| Local INT constant              | c + i            | ci         | ciMaxLanes             |
+---------------------------------+------------------+------------+------------------------+
| Global TIME constant            | g + c + t        | gct        | gctYellowDuration      |
+---------------------------------+------------------+------------+------------------------+
| **POU interfaces (Examples)**   |                  |            |                        |
+---------------------------------+------------------+------------+------------------------+
| Internal (local) BOOL           | _ + x / _ + xi   | _x / _ix   | _xEnabled / _xiStart   |
+---------------------------------+------------------+------------+------------------------+
| Input BOOL                      | in + x           | inx        | inxiStart              |
+---------------------------------+------------------+------------+------------------------+
| Output BOOL                     | q + b            | qx         | qxRedLamp              |
+---------------------------------+------------------+------------+------------------------+
| Input-Output STRUCT             | io + st          | iost       | iostSharedData         |
+---------------------------------+------------------+------------+------------------------+
| Input-Output array of FBs       | io + a + fb      | ioafb      | ioafbTrafficLights     |
+---------------------------------+------------------+------------+------------------------+
**Table 2.5: Naming Prefixes for Program Organization Units (POU) and Data Types (DUT)**
+----------------------+---------+----------------------------+--------------------------------------------------+
| Object type          | Prefix  | Example                    | Comment                                          |
+======================+=========+============================+==================================================+
| **PROGRAM**          | PRG_    | PRG_Main, PRG_SafetyLoop   | Main executable programs.                        |
+----------------------+---------+----------------------------+--------------------------------------------------+
| **FUNCTION_BLOCK**   | FB_     | FB_Controller, FB_Motor    | Blocks that have state (internal variables).     |
+----------------------+---------+----------------------------+--------------------------------------------------+
| **FUNCTION**         | F_      | F_CalculateCRC, F_Round    | Stateless computational units.                   |
+----------------------+---------+----------------------------+--------------------------------------------------+
| INTERFACE            | I_      | I_TrafficLight, I_Actuator | Contracts for OOP polymorphism realization.      |
+----------------------+---------+----------------------------+--------------------------------------------------+
| METHOD               | M_      | M_UpdateState              | M_ + Method name --- verb.                       |
+----------------------+---------+----------------------------+--------------------------------------------------+
| PROPERTY             | P_      | P_CurrentState             | P_ + Property name --- noun.                     |
+----------------------+---------+----------------------------+--------------------------------------------------+
| ENUM                 | E_      | E_SystemState, E_PhaseID   | Typed sets of named constants.                   |
+----------------------+---------+----------------------------+--------------------------------------------------+
| STRUCT               | ST_     | ST_PhaseTimings            | Composite data types.                            |
+----------------------+---------+----------------------------+--------------------------------------------------+
| **ALIAS**            | T_      | T_alrVectorN               | Type aliases.                                    |
+----------------------+---------+----------------------------+--------------------------------------------------+
| **UNION**            | U_      | U_DataConverter            | For working with different data representations. |
+----------------------+---------+----------------------------+--------------------------------------------------+
| **Global Lists**     | GVL_    | GVL_Config, GVL_Hardware   | Global variables.                                |
+----------------------+---------+----------------------------+--------------------------------------------------+
**Table 2.6: Prefixes for Generic POU**
+----------------------+-------------+-----------------+--------------------------------------------------------------------+
| **Interface type**   | **Prefix**  | **Example**     | **Comment**                                                        |
+======================+=============+=================+====================================================================+
| VAR_GENERIC          | gen_        | gen_anyValue    | **Generic variable.** Type is determined during instance creation. |
+----------------------+-------------+-----------------+--------------------------------------------------------------------+
| VAR_GENERIC CONSTANT | gen_c       | gen_canyDefault | **Generic constant.**                                              |
+----------------------+-------------+-----------------+--------------------------------------------------------------------+
**3. Naming principle at the POU interface boundary (Root Name Identity)**
**3.1. Definition**
**Root Name Identity Principle** --- is a naming rule according to which when transferring data between two program organization units (POU) via their interfaces (VAR_INPUT, VAR_OUTPUT, VAR_IN_OUT), the main part of the variable name (root name) must remain unchanged. Only the prefixes indicating the direction of data flow ([q] for output, [in] for input, [io] for in-out) change.
- **Root Name:** The part of the variable name following the prefixes that describes its logical essence (e.g., StartCycle, PhaseIsActive, EmergencyMode).
- **POU Interface Boundary:** The place in the code where one POU (child) is called from another (parent) and the mapping of their interface variables occurs.
**3.2. Formalized rule**
When connecting the output variable q[...]RootName of a parent POU (or the output of a child POU instance) with the input variable in[...]RootName of another child POU, their RootName must be strictly identical.
Formally, for any assignment at the POU interface boundary:
POU_Instance.ixRootNameA := Source.qxRootNameB
the condition RootNameA = RootNameB must be met.
**3.3. Justification and goals**
The application of this principle aims to achieve the following engineering goals:
1.  **Traceability:** Provides the ability to unambiguously and quickly trace the path of any signal in the system, from its generation to all points of consumption. Text search by root name becomes an effective tool for analyzing data flows.
2.  **Cognitive load reduction:** Eliminates the need for the developer to remember or search for matches between semantically equivalent but differently named variables (e.g., qxEnableOutput and inxStartOperation). This minimizes the risk of human error during the coding phase.
3.  **Self-documenting code:** The code snippet that implements the POU call becomes intuitively clear without additional comments, since the logical connection between variables is obvious from their names.
4.  **Development unification:** Promotes the formation of a unified programming style within the project or team, which simplifies teamwork and code review.
**3.4. Exceptions and limitations**
The principle applies to all internal modules of the project. An exception can be made when integrating external, third-party libraries that do not adhere to this standard. In such cases, at the point of calling the external POU, there must be a comment explaining the name mapping logic.
**Principle:**
**Local Identity of the Root Name and Hierarchical Signal Transformation**
**1. Scope of the Identity Principle**
The principle of root name identity acts **locally**, within the same level of abstraction. It is applied exclusively at a specific **POU Interface Boundary**, i.e., at the place where a child POU instance is called from a parent POU. Its main goal --- is to ensure maximum transparency and traceability of data transfer between two directly connected modules.
This principle **does not require** the signal's root name to remain unchanged along its entire path through the full hierarchy of calls from the highest to the lowest level.
**2. Mechanism of hierarchical signal transformation**
In a complex hierarchical system, each functional block acts as a **signal transformer**. It receives a set of input data, performs operations specific to its abstraction level, and generates a new set of output data. These output data, in turn, serve as inputs for lower-level blocks.
Let's consider the signal flow using an example of two hierarchy levels:
**Level 1: FB_Controller (Parent) -> FB_MainStaticPhasesManager (Child)**
- **FB_Controller** (top-level manager) operates with general concepts, such as "start entire cycle". It generates the corresponding output signal.
- Example of an output in FB_Controller: qxStartMainCycle : BOOL;
- **POU Interface Boundary:** When calling FB_MainStaticPhasesManager, its input responsible for starting receives this signal. According to the identity principle, their root names at this boundary must match.
- Example of an input in FB_MainStaticPhasesManager: inxStartMainCycle : BOOL;
- Call code in FB_Controller: fbMainPhasesManager(inxStartMainCycle := qxStartMainCycle, ...);
**Level 2: FB_MainStaticPhasesManager (Parent) -> FB_StaticTrafficPhase (Child)**
- **FB_MainStatic_PhasesManager** (mid-level manager) now performs its specific task. It receives the general command inxStartMainCycle and, based on its internal logic (e.g., state machine), transforms it into a more specific command: "generate an impulse to start a specific phase F1".
- Example of an output in FB_MainStaticPhasesManager: qxStartPhasePulse : BOOL;
- **POU Interface Boundary:** When calling a specific phase instance, e.g., fbPhaseF1, its input receives this new, transformed signal.
- Example of an input in FB_StaticTrafficPhase: inxStartPhasePulse : BOOL;
- Call code in FB_MainStaticPhasesManager: fb_Phase_F1(ixStartPhasePulse := qxStartPhasePulse, ...);
**Conclusions from the example:**
- The root name StartMainCycle is local to the boundary Controller <-> PhasesManager.
- The root name StartPhasePulse is local to the boundary PhasesManager <-> TrafficPhase.
- The system does not create an end-to-end chain of transferring identical names. Instead, at each hierarchy level, a **logical transformation** of the signal occurs, accompanied by a change in its semantic meaning and, accordingly, its root name.
Although end-to-end chains of identical names are theoretically possible (for example, for the EmergencyMode signal, which can pass through several levels unchanged), this is rather an exception than the rule. The standard architecture assumes exactly the transformation of signals at each level of abstraction.
**Two BOOL states: IMPULSE and STATE.**
A key principle that distinguishes PLC programming from IT.
In the PLC world, a BOOL variable is not just "true" or "false", it is a model of physical behavior.
Any boolean variable in PLC logic performs one of two roles:
1.  **IMPULSE (_xi\\inxi\\qxi\\ioxi)**
- **What it is:** A signal that is TRUE for only **one single program cycle**.
- **Purpose:** Represents an **event** --- something that happened exactly at this moment (button press, beam crossing, timer completion).
- **Created** using:
- "Change Detection (_cd_)" pattern;
- "Manual Top Front (_mtf_)" pattern (R_TRIG equivalent);
- "Manual Back Front (_mbf_)" pattern (F_TRIG equivalent);
- Output from an R_TRIG block (rising edge);
- Output from an F_TRIG block (falling edge).
- **Analogy:** A camera flash.
2.  **FLAG/STATE (_x\\inx\\qx\\iox)**
- **What it is:** A signal that is TRUE (or FALSE) for an **extended period**, until some condition changes it.
- **Purpose:** Represents a **state** of the system or object (motor is on, valve is open, manual mode is active).
- **How it is created:**
- Simple assignment (:=) --- "Mirror". This method **has no memory**. The state of the flag in each cycle is calculated "from scratch" and is a direct, instantaneous reflection of current conditions.
- Latching logic (Set/Reset) --- "Latching button". This method **has memory**. It allows capturing an event that occurred and storing this state until an explicit reset command is received. Implementation:
- S= operator (Set and latch TRUE)
- R= operator (Reset and latch FALSE)
- Classic method: Run := (Start OR Run) AND NOT Stop
- **Analogy:** A light switch.
**Marking prefix:**
For BOOL data type variables, use additional prefixes:
Imp_ (impulse) -- _xiStart
Flg_ (flag) -- _xMotorOn
**Example:**
IF _xiStart THEN
_xMotorOn S= TRUE;
END_IF;
**Timers (TON, TOF, TP) can be a source for both types of boolean variables, but essentially their direct output (Q) is always a Flag/State.**
**Application:**

**1. Direct output .Q --- is always a Flag/State (_x\\inx\\qx\\iox)**
By definition, any timer creates a signal that lasts **longer than one PLC cycle**. And any signal lasting longer than one cycle --- is a **state**.
- **TON.Q:** This is a flag indicating the state **"On-delay has finished, and the input is still active"**.
- **TOF.Q:** This is a flag indicating the state **"Input is active OR the off-delay has not finished yet"**.
- **TP.Q:** This is a flag indicating the state **"A pulse of a fixed length is currently active"**. Although it is called "pulse", it lasts for a certain time and therefore is a state.
**Example of direct use as a flag:**
(* Turn on the conveyor for 10 seconds after pressing the button *)
VAR
> _xiStartCommand : BOOL;
> _tpConveyorRunTime : TP;
> _xConveyorMotorOn : BOOL;
END_VAR
> tpConveyorRunTime(IN:= _xiStartCommand, PT:= T#10S);
> // The .Q output is a flag indicating the state "conveyor should be running"
> _xConveyorMotorOn := _tpConveyorRunTime.Q;

**2. How timers become a source for Impulses (Imp)**
Although the direct output .Q is a flag, we can use the **change of this state** to create a single-cycle pulse. That is, we apply the already known **edge detection patterns** to the timer output:
- "Change Detection" pattern;
- "Manual Top Front (_mtf_)" pattern (R_TRIG equivalent);
- "Manual Back Front (_mbf_)" pattern (F_TRIG equivalent);
- R_TRIG block (rising edge);
- F_TRIG block (falling edge).
**Example of pulse creation:**
(* Issue a load command exactly 5 seconds after the part is in position *)
VAR
> _xPartInPosition : BOOL;
> _tonLoadDelay : TON;
> _rtrTimerFinished : R_TRIG; // Rising edge detector for timer output
> xiStartLoading : BOOL; // Final impulse -- command
END_VAR
// Start the timer when the part is in place
_tonLoadDelay(IN:= _xPartInPosition, PT:= T#5S);
// "Catch" the moment when the timer output .Q changes from FALSE to TRUE
_rtrTimerFinished(CLK:= _tonLoadDelay.Q);
// The detector's result is our impulse
_xiStartLoading := _rtrTimerFinished.Q;
Here we used the **state** _tonLoadDelay.Q to generate the **event** _xiStartLoading.
**Summary table**
+---------+-------------------------------------------------+--------------------------------------+
| Timer   | Direct output .Q (essentially)                  | How can it create an Impulse?        |
+=========+=================================================+======================================+
| TON     | Flag: "On-delay finished & input active"        | Edge detection (R_TRIG) on output .Q |
+---------+-------------------------------------------------+--------------------------------------+
| TOF     | Flag: "Input active OR off-delay active"        | Edge detection (F_TRIG) on output .Q |
+---------+-------------------------------------------------+--------------------------------------+
| TP      | Flag: "Pulse of fixed length is active"         | Edge detection (F_TRIG) on output .Q |
+---------+-------------------------------------------------+--------------------------------------+

**3. Rule for Impulse variables (_xi........[Action][Object])**
Formula: **_xi...[Action][Object]**
Justification: When a programmer sees the technical prefix **[_xi]**, they understand that it's an instantaneous event, and immediately look at the beginning of the name for the answer to the question: **"What happened?"**.
**Examples:**
- _xiPressEmergencyButton (Emergency stop button pressed)
- _xiStartMainCycle (Main cycle started)
- _xiResetFaults (Faults reset)

**4. Rule for Flag/State variables (_x........[[Statement-Name[Statement]])**
For variables denoting a state (flag), the positive statement describing this state is placed at the end of the Statement-Name (acting as a suffix).
Formula: **_x[Object][State]**
Justification: When a programmer sees the technical prefix **[_x......]**, they understand that it's a prolonged state, and immediately look at the end of the name for the answer to the question: **"In what state is the object?".**
**Examples:**
- _xMotorOn (Motor is in the "On" state)
- _xSystemReady (System is in the "Ready" state)
- _xManualModeActive (Manual mode is in the "Active" state)
**Summary table**
+-----------------+-----------------------+----------------------+------------------------------+
| Variable type   | **Structure**         | **Example**          | **How to read?**             |
|                 |                       |                      |                              |
|                 | **Statement-Name**    |                      |                              |
+=================+=======================+======================+==============================+
| Impulse (Event) | [Action][Object]      | _xiPressButtonStart  | Event:                       |
|                 |                       |                      |                              |
|                 |                       |                      | "Start button pressed"       |
+-----------------+-----------------------+----------------------+------------------------------+
| Flag (State)    | [Object][State]       | _xMotorOn            | State:                       |
|                 |                       |                      |                              |
|                 |                       |                      | "Motor is in the 'On' state" |
+-----------------+-----------------------+----------------------+------------------------------+
****
The goal is to make the code self-documenting, eliminate any possible ambiguity, and allow the programmer to instantly understand what the TRUE state means for a specific variable, without studying additional code.
**Practical Application**
**Recommended approach: _xConveyorMotorOn**
- **What TRUE means:** Motor is turned on.
- **Reading the code:**
- IF _xConveyorMotorOn THEN... --- this line reads absolutely naturally: "If the flag 'Motor On' is true, then...".
- IF NOT _xConveyorMotorOn THEN... --- the opposite state also reads easily: "If not 'Motor On', then...".

**Why it works: Technical justification**
The effectiveness of this approach is based on two fundamental aspects of PLC operation:
1.  **Passive default state:** Boolean variables are in the FALSE state by default. This is a passive, "silent" state, in which the program, figuratively speaking, "sleeps", waiting for an event.
2.  **Active state for action:** The IF construct defaults to reacting specifically to the TRUE value. This is an active, "operating" state that triggers logic only when the required positive condition is met.
When these two facts are combined, a variable name like _xSystemReady becomes incredibly informative. Its FALSE state does nothing, and its TRUE state triggers logic, and the whole construct reads as a simple, understandable sentence: "If system is ready, then...". This is a trivial but reliable foundation for writing clean code.
**Conclusion**
**The positive naming principle** with the addition of suffixes such as ...On, ...Active, ...Enabled, ...Ready, ...Fault, makes the code **self-documenting**. This eliminates any possible ambiguity and allows instant understanding of exactly what the TRUE state means for this specific variable, without studying additional code.

**Use of standardized abbreviations and acronyms**
**1. Purpose and Principle**
This section regulates the use of abbreviations and acronyms in identifiers. The goal is to reduce the length of names without losing semantic clarity, which is achieved by adhering to the principle of centralized definition.
The main principle is that any abbreviation used in the project must be clearly defined in the accompanying document --- **"Project Dictionary of Abbreviations"**.
**2. Project Dictionary of Abbreviations**
A mandatory requirement for every project is the creation and maintenance of a "Project Dictionary of Abbreviations". This document is the single source of truth for all abbreviations used in the code.
**Purpose of the dictionary:**
- **Unification of terminology:** Ensures that all members of the development team use the same abbreviations for the same domain concepts.
- **Prevention of ambiguity:** Eliminates the possibility of different interpretations of identifiers.
- **Simplification of onboarding:** Allows new project members to quickly familiarize themselves with the adopted terminology.
The process of creating the dictionary is an integral part of the domain analysis and contributes to the formation of a unified mental model of the system.
**3. Application rules**
- Abbreviations and acronyms used in identifiers must be taken exclusively from the approved "Project Dictionary of Abbreviations".
- The abbreviation replaces the corresponding full term within the PascalCase name.
- Industry-standard acronyms (e.g., PID, PLC, HMI, TCP) must also be included in the dictionary for the completeness of the standard.
**4. Example table from the Dictionary of Abbreviations**
+-----------------------------+----------------------+-------------------------+
| Full term (English)         | Abbreviation         | Usage example           |
+:============================+:=====================+:========================+
| Pressure                    | Prs                  | rPrsInlet_bar           |
+-----------------------------+----------------------+-------------------------+
| Temperature                 | Tmp                  | rTmpBearing_degC        |
+-----------------------------+----------------------+-------------------------+
| Conveyor                    | Cnv                  | fbCnvMain               |
+-----------------------------+----------------------+-------------------------+
| Sensor                      | Sen                  | xSenPartPresent         |
+-----------------------------+----------------------+-------------------------+
| Actuator                    | Act                  | fbActGripper            |
+-----------------------------+----------------------+-------------------------+
| Controller                  | Ctrl                 | fbPidCtrl_Pressure      |
+-----------------------------+----------------------+-------------------------+
| Setpoint                    | SP                   | rPressure_SP_bar        |
+-----------------------------+----------------------+-------------------------+
| Actual Value                | PV                   | rPressure_PV_bar        |
+-----------------------------+----------------------+-------------------------+
| Command                     | Cmd                  | dwMotorCmd              |
+-----------------------------+----------------------+-------------------------+
| Feedback                    | Fdbk                 | dwMotorFdbk             |
+-----------------------------+----------------------+-------------------------+
| Manual                      | Man                  | xModeMan                |
+-----------------------------+----------------------+-------------------------+
| Automatic                   | Auto                 | xModeAuto               |
+-----------------------------+----------------------+-------------------------+

**Structure of POU commenting (6 mandatory levels)**

Level 1: One-line summary (Top Line)
The first line of the file --- is a single line comment containing a clear and comprehensive name of the function in one sentence.
Example: `(* Four-quadrant arctangent of two real numbers. *)`

Level 2 : Second line -- short characteristic of POU\\DUT.
Example: ` (* Conversion of degrees to radians: rad = deg * (PI / 180) *)`

Level 3: Variable comments (Declaration)
Next to each variable in `VAR` blocks, there must be a `//` comment explaining its role and units of measurement.
Example:
`
VAR_IN_OUT
iostMat6x6 : ST_SpatialMatrix6x6_4x3x3; // Input matrix (Read-Only, does not mutate)
END_VAR
VAR
_lrDetA : LREAL; // Determinant of the upper left block (M_ww)
_lrDetS : LREAL; // Schur complement determinant
_stA_inv : ST_Mat3x3; // Inverse matrix M_ww
_stTemp1 : ST_Mat3x3; // Intermediate calculation: A^-1 * B
_stTemp2 : ST_Mat3x3; // Intermediate calculation: C * (A^-1 * B)
_stS : ST_Mat3x3; // Schur complement matrix
END_VAR
`
Level 4: Mathematical logic (Logic Block)
Between the declaration section (`END_VAR`) and the implementation section, a general descriptive comment `(* *)` with an explanation of the algorithm and formula is placed.
Example:
`
(*
MATHEMATICAL LOGIC:
The calculation of the 6x6 determinant is reduced to operations on 3x3 blocks.
This guarantees a constant execution time (Hard Real-Time) and prevents
the destruction of input data (the iostMatrix matrix remains intact).
*)
`
Level 5: Commenting steps (Step Comments)
Comments to functional blocks are written using `//` and are **aligned to the right**. This visually separates the algorithm from the code.
Example:\
`\
_lrDetA := F_Math_Det_Mat3x3(iostMat3x3 := iostMatrix.M_ww);	// 1. Determinant of the rotation block (A = M_ww)
IF ABS(_lrDetA) \< clrEpsilon THEN								// Check for block A singularity
F_Math_Det_SpatialMatrix := 0.0;								// If the principal minor is zero, the Schur method via block A is impossible.
RETURN;															// For spatial mass matrices (Inertia) and DLS-Jacobians, this block is ALWAYS > 0.
END_IF;															// If the algorithm reached here, it means a singular or empty matrix was passed.

F_Math_Inv_Mat3x3_OK(iostMatrix := iostMatrix.M_ww, iostResult := _stA_inv);	// 2. Inverse of block A (A^-1)
F_Math_Mul_Mat3x3_Mat3x3(	iostMat3x3_A := _stA_inv,							// 3. Schur complement calculation: S = D - C * A^-1 * B
							iostMat3x3_B := iostMat6x6.M_wv,					// 3.1: Temp1 = A^-1 * M_wv
							iostMat3x3_Result := _stTemp1);
F_Math_Mul_Mat3x3_Mat3x3(	iostMat3x3_A := iostMat6x6.M_vw, // 3.2: Temp2 = M_vw * Temp1
							iostMat3x3_B := _stTemp1,
							iostMat3x3_Result := _stTemp2);
							
F_Math_Sub_Mat3x3_Mat3x3(	iostMat3x3_A := iostMatrix.M_vv, // 3.3: S = M_vv - Temp2
							iostMat3x3_B := _stTemp2,
							iostMat3x3_Result := _stS);
_lrDetS := F_Math_Det_Mat3x3(iostMat3x3 := _stS);	// 4. Schur complement determinant (S)
F_Math_Det_SpatialMatrix := _lrDetA * _lrDetS;		// 5. Final result\
`
Level 6: Detailed explanations (POU Detailed Info)
At the end of the file, a maximally detailed comment `(* *)` is placed, which explains the architectural features and advantages of the implementation.

Example_1:
`(*
Transposition of a 3x3 matrix (A^T): reflection of elements across the main diagonal.
Geometric meaning: for a rotation matrix R in SO(3), transposition = inversion (R^T = R^-1).
In-place safety: three buffer variables guarantee a correct result even if
iostMatrixA and iostResultMatrix point to the same memory area.
*)`

Example_2:
`(*
DATA TYPE PASSPORT: ST_RobotConfiguration_ (ROM LEVEL / DIGITAL TWIN)
DESCRIPTION:
This is the main "root" structure of the RoboCore project. It is a complete parametric description of the robot's hardware.
The SoA (Structure of Arrays) architectural approach is implemented here, which allows grouping data by domains
(physics, electricity, safety). This facilitates code reading and optimizes PLC cache memory performance during
mass calculations in FOR loops.
LOGICAL GROUPS AND THEIR ROLE:
1. Metadata and Timing (sRobotName, uiAxesCount, lrCycleTime_dt):
Define the context of the mathematical core operation. `uiAxesCount` acts as a "stop signal" for all
iterative algorithms, limiting the number of calculations to the actual number of joints.
`lrCycleTime_dt` is the base integration step for motion profile generators.
2. Geometry (stBaseOffset_P, stToolCenterPoint_TCP, astJointGeometry):
Used by the Bootloader to construct screw axes (S_list) and the M_Home matrix.
This is the basis for solving forward and inverse kinematics (FK/IK).
Coordinate of joint i: Q_i = stBaseOffset_P + Sum(VektorL_1 ... VektorL_i).
3. Dynamics (astJointDynamics, stActivePayload):
Foundation for the Recursive Newton-Euler Algorithm (RNEA). Allows calculating the torque (Torque).
Equation of motion: Tau = M(q)·ddq + c(q, dq) + g(q) + f(dq)
where the masses and inertias of the links form the mass matrix M(q) and the gravity vector g(q).
4. Electromechanics (astJointElectromechanics, astJointMechanics):
Translation of mathematical calculations into physical signals of the drives.
Phase current is calculated as: I = Tau / K_t, where K_t --- is the motor torque constant.
Mechanics takes into account backlash and stiffness to compensate for elastic deformations.
5. Safety (astJointSafety, stEnvironment, stSelfCollision):
The last software barrier before mechanical destruction. Checks conditions:
LimitMin <= q <= LimitMax AND Abs(Torque_calc) <= LimitTorque.
Also monitors the distance to external obstacles and self-collision of links.
ARCHITECTURAL ADVANTAGE:
Thanks to the SoA structure, the parameters of the entire robot are represented as a set of tables.
This makes the structure an ideal "transport" for passing data between the model initializer
and the Runtime core. Any manipulator --- from 1 to N axes --- is now described.
6. ROOT NAME IDENTITY: When passing a signal between POUs (at the junction), the RootName remains identical, only the prefix changes (e.g., `qxStartMain` -> `inxStartMain`).
7. POU/DUT OBJECTS: PRG_(PROGRAM), FB_(FUNCTION_BLOCK), F_(FUNCTION), I_(INTERFACE), M_(METHOD) (Verb), P_(PROPERTY) (Noun), E_(ENUM), ST_(STRUCT), T_(ALIAS), U_(UNION), GVL_(Global lists).
****
5. STEP_COMMENTS (In code body): // [Step explanation].
Strictly align to the right side opposite to executable lines.
6. PASSPORT (End of file):
Detailed summary.
(*
[Technical passport: architectural nuances, geometry, SoA]
*)
**POU CALLING CONVENTION on Structured Text in CODESYS:**
Strictly follow during ST code generation.
1. FUNDAMENTAL RULE (>1 parameter): A call MUST be multi-line with explicit parameter passing (Named Arguments). Each argument on a new line with indentation.
2. CRITICAL PROHIBITION: Implicit (positional) parameter passing (e.g., F_Block(A, B)) is STRICTLY PROHIBITED for any POUs.
3. EXCEPTION (1 parameter): A single-line call is allowed EXCLUSIVELY for exactly 1 parameter. Explicit input naming (inArg := Value) REMAINS MANDATORY.
Standard (>1):
F_Check(
iostPos := _stPos,
inlrRad := _lrRad);
Standard (1): _lrRad := F_DegToRad(inlrDeg := _lrKut);
**FUNCTION CREATION PROTOCOL on Structured Text in CODESYS (PURE FUNCTIONS & VAR_IN_OUT):**
1. DOCTRINE: All mathematical functions MUST be "pure" (Pure Functions). It is prohibited to change input data.
2. SIGNATURE: Strict parameter passing standard: (Input_A, Input_B, Result).
3. MEMORY OPTIMIZATION: All complex types (ST_Mat3x3, ST_Vec3) are passed EXCLUSIVELY via VAR_IN_OUT block for pass-by-reference (no copying overhead).
4. MUTATION: If mutation is required, upon calling, the variable is passed simultaneously as input and result: F_Math(MyMat, Delta, MyMat).
5. SPEED: All matrix/vector operations are expanded (Loop Unrolling). It is prohibited to use FOR loops for basic 3x3 linear algebra.
**COMPLEX TYPE PASSING PROTOCOL (VAR_IN_OUT) on Structured Text in CODESYS:**
1. SCOPE: Absolutely all types of POU (PROGRAM, FUNCTION_BLOCK, FUNCTION).
2. FUNDAMENTAL RULE: All complex data types (structures, arrays, DUTs, e.g., ST_Mat3x3, ST_Vec3) are passed EXCLUSIVELY through the VAR_IN_OUT declaration block (pass-by-reference).
3. PROHIBITION: It is STRICTLY PROHIBITED to pass complex types through VAR_INPUT or VAR_OUTPUT to avoid memory copying overhead.
**CONSTANT LOCALIZATION PROTOCOL (ALIASING) IN POU in CODESYS on Structured Text:**
1. DOCTRINE: Any POU is an autonomous black box.
2. PROHIBITION: Direct use of global constants (GC_Constants.gclrZERO) in formulas within the code body is STRICTLY PROHIBITED.
3. IMPLEMENTATION: All necessary constants are imported EXCLUSIVELY through a local VAR CONSTANT block in the declaration.
4. DECLARATION PATTERN: c[Type][Name] : [Type] := [GVL].gc[Type][Name];
Example 1: clrZERO : LREAL := GC_Constants.gclrZERO;
Example 2: cstMat3x3_Identity : ST_Mat3x3 := GC_Constants.gcstMat3x3_Identity;