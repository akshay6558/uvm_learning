# UVM Mastery: Practical AXI Verification Journey

Welcome to the **UVM Mastery Course**. This learning path is designed to teach you the Universal Verification Methodology (UVM) using a practical, industry-standard approach. Instead of abstract concepts, we will build a reusable Verification IP (VIP) for the **AXI protocol**.

## 🎯 Course Philosophy
This course focuses on **why** UVM is necessary. We will explicitly compare UVM techniques (like objection handling and phasing) to standard SystemVerilog to demonstrate UVM's power in real-world scenarios.

The course is structured around **Chapters**. Each chapter contains:
1. **Theory:** Explanations of core UVM concepts and their practical applications.
2. **Checkpoints:** Questions to verify your understanding before writing code.
3. **Practice:** Hands-on SystemVerilog files containing `// TODO` comments.
4. **Solutions:** Fully working reference implementations.

---

## 📚 Course Curriculum

### Chapter 1: Advanced Stimulus Generation
* **Focus:** Sequence generation, Virtual Sequences, and Sequencers.
* **Why it matters:** Learn how to create complex, randomized stimulus scenarios (from basic reads/writes to complex interleaved traffic) and control them via Virtual Sequences.
* **Directory:** `chapter_01_stimulus_generation/`

### Chapter 2: Observation & Phases
* **Focus:** Monitors, Data Capture, Objections, Phase Coordination, and Drain Time.
* **Why it matters:** This chapter highlights where standard SystemVerilog fails. Learn how to safely capture the *very last* transaction before a reset using `extract_phase`, `check_phase`, and UVM objections (`set_drain_time`).
* **Directory:** `chapter_02_observation_and_phases/`

### Chapter 3: Analysis & Metrics
* **Focus:** Scoreboards, Reference Models, and Functional Coverage.
* **Why it matters:** Once data is captured, how do we prove it's correct? Learn how to build predictive reference models, compare results in a scoreboard, and measure verification completeness using UVM Coverage collectors.
* **Directory:** `chapter_03_analysis_and_metrics/`

### Chapter 4: VIP Encapsulation & Configuration
* **Focus:** Building a reusable VIP, Agents, and `uvm_config_db`.
* **Why it matters:** Learn how to package your Sequences, Monitors, and Scoreboards into a reusable "Agent". We will create a configuration object to control VIP behavior (e.g., active vs. passive mode, enabling coverage, injecting errors) without changing source code.
* **Directory:** `chapter_04_vip_encapsulation/`

### Chapter 5: UVM Register Abstraction Layer (RAL)
* **Focus:** Modeling and testing memory-mapped registers.
* **Why it matters:** *Coming Soon.* Learn how to use UVM RAL to abstract away bus protocols when verifying register spaces.
* **Directory:** `chapter_05_uvm_ral/`

---

## 🚀 How to Use This Course
1. Open a chapter directory and read its `README.md` for theory.
2. Review the `checkpoints.md` file to test your knowledge.
3. Navigate to the `practice/` folder and implement the missing logic marked by `// TODO` comments.
4. Compare your work against the `solutions/` folder.

Good luck on your journey to mastering UVM!