# Adaptive Traffic Light Control System 🚦

![CODESYS](https://img.shields.io/badge/CODESYS-V3.5_SP21-blue.svg)
![Language](https://img.shields.io/badge/Language-Structured_Text-green.svg)
![License](https://img.shields.io/badge/License-MIT-lightgray.svg)

A digital twin of a real-world traffic intersection (Czluchow, Poland) and a comprehensive adaptive traffic control system created from scratch. The project is developed in **CODESYS** using **Structured Text (IEC 61131-3)**.

🎥 **[Full Video Presentation of the Project on YouTube](https://youtube.com/channel/UCr38-ld72-vjGdFd3fsaA1A)**

---

## 📖 About the Project

The goal of this project was an in-depth mastery of Object-Oriented Programming (OOP) in PLCs, modular development, software architecture, data structuring, and algorithm optimization.

The foundation is a real-world object (the largest intersection in the city: [Google Maps](https://maps.app.goo.gl/J1gw4eKrhaXu6v9y9)). By means of visual observation, a complete reverse engineering of its structure and operational logic was carried out.

**All algorithms (including mathematics, traffic simulator, and adaptive logic) were written completely from scratch without the use of third-party libraries.**

---

## ✨ Key Features

- **No Third-Party Dependencies:** The project runs in the standard free CODESYS environment.
- **Scalability:** The flexible software core can scale from a simple T-junction to an X-junction with 12 entry lanes without rewriting the code.
- **Multilingual HMI:** Visualization supports 4 languages (English, German, Polish, Ukrainian) via native `Text List`.
- **Deep Modularity:** Clear separation of business logic, safety, data management, and visualization.

---

## 🏗 Architecture and Modules (POUs)

The project is built on the principle of deep multi-level modularity. Main modules:

### 1. Traffic Orchestrator & Command Executor
The logic controller that synchronizes the operation of all actuators. The visualization on the main screen demonstrates the connection of exactly **physical** (not logical) inputs and outputs (intersection model).

### 2. Settings Manager
An isolated safety module that acts as a protective gateway between the HMI and the main controller.
- An operational settings screen for quick parameter changes.
- A critical settings dialog with a **transactional validation principle** ("all or nothing") to ensure system integrity.

### 3. Adaptive Logic
Analyzes intersection data in real-time and makes decisions:
- **Phase Skipping:** If there is no traffic waiting in the lanes.
- **Phase Prolongation:** In case of local and global traffic congestion.
- **Early Termination:** Upon meeting conditions (min. time worked + no traffic + presence of pedestrian requests).
*The logic's operation is visualized on a separate HMI telemetry screen.*

### 4. Intersection Data Simulator (MOCK-simulator)
An independent, multi-parameter module that generates dynamic traffic simulation (imitating the operation of CCTV cameras and induction loops).
- Schematic dynamic visualization of traffic flow.
- A group of hierarchical HMI screens for fine-tuning car generation parameters.

---

## 🛠 Requirements and Execution

- **Development Environment:** CODESYS V3.5 SP21 Patch 1 (64 bit) or newer.
- **Libraries:** No external libraries are required. Only standard CODESYS packages.
- **Execution:** Download the `AdaptiveTrafficLightControl_DK22-DK25_CODESYS.projectarchive` file from the **[Releases](../../releases/latest)** section of this repository(or use this alternative Google Drive link: https://drive.google.com/drive/folders/1P619CBIfJyTh8SYTZRu7tSgysg4Qu9o8?usp=drive_link). Open it in CODESYS, compile, and run the simulation. Open WebVisu or TargetVisu for management.

---

## 📚 Documentation:
- Object technical documentation: Full description of structure and logic specification: [Traffic_Control_Project_DK22_DK25_Intersection_Czluchow_Poland.md](Traffic_Control_Project_DK22_DK25_Intersection_Czluchow_Poland.md)
- Unified Naming Convention: [Naming_Convention_for_CODESYS_ST.md](Naming_Convention_for_CODESYS_ST.md)
- Project structure: [PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md)

---

## 👨‍💻 About the Author

I am an automation systems engineer passionate about solving complex architectural problems.
Prior to this project, I successfully completed the automation of a welding process through offline robot programming in **RoboDK** (see my [example on the RoboDK website](https://robodk.com/example/Material-Handling-and-Welding-with-Fanuc-and-KUKA)).

My interests in industrial automation cover:
1. **Robot Kinematics (SoftMotion):** Control of N-axis kinematic chains.
2. **Renewable Energy:** Automation of wind turbines.
3. **Bioengineering:** Control of bioreactors.
4. **Agro-industry:** Automation of livestock breeding complexes.

🤝 **I am open to new career opportunities in the field of industrial automation and PLC programming.**
If your team is looking for an engineer for non-standard challenges — I would be glad to talk!

📧 **Contacts:**
- **LinkedIn Profile:** [Yevhenii Kutei](https://www.linkedin.com/in/yevhenii-kutei-08651b351)
- **YouTube Channel:** [Yevhenii Kutei](https://youtube.com/channel/UCr38-ld72-vjGdFd3fsaA1A)
