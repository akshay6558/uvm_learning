# Phase 3: TLM and Scoreboards

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. ✅ Understand Transaction Level Modeling (TLM) in UVM.
2. ✅ Implement a monitor that broadcasts transactions using TLM analysis ports.
3. ✅ Build a scoreboard with TLM analysis exports.
4. ✅ Compare predicted results with actual transactions in the scoreboard.
5. ✅ Connect monitor and scoreboard within the environment using TLM connections.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md             # This file
│
├── Monitors & TLM Ports:
│   ├── axi_monitor.sv           # TODO 1: Monitor TLM analysis port
│   └── axi_monitor_SOLUTION.sv  # Solution for reference
│
├── Scoreboards & TLM Exports:
│   ├── axi_scoreboard.sv        # TODO 2: Scoreboard TLM export & comparison
│   └── axi_scoreboard_SOLUTION.sv # Solution for reference
│
├── Environment & Connections:
│   ├── axi_env.sv               # TODO 3: TLM connection
│   └── axi_env_SOLUTION.sv      # Solution for reference
```

---

## 🎓 Learning Path

### **Step 1: Monitor with TLM Analysis Port**
- Complete `axi_monitor.sv`
- Understand how monitors passively observe signals
- Learn how to broadcast transactions using `uvm_analysis_port`

### **Step 2: Scoreboard with TLM Analysis Export**
- Complete `axi_scoreboard.sv`
- Understand the `write()` function implementation
- Learn how to store expected data and compare with actual data

### **Step 3: Environment Connections**
- Complete `axi_env.sv`
- Connect the monitor's port to the scoreboard's export in the `connect_phase`

---

## 🔑 Key Concepts

### **TLM Analysis Ports and Exports**

TLM analysis ports allow components to broadcast transactions to zero, one, or multiple connected components without knowing who is receiving them.

```mermaid
graph LR
    A[Monitor: uvm_analysis_port] -- write(req) --> B[Scoreboard: uvm_analysis_imp];
```

---

## 📝 TODO Checklist

- [ ] Study TLM concept in `docs/concepts/02_tlm_and_scoreboards.md`
- [ ] Complete TODO 1: axi_monitor.sv
- [ ] Complete TODO 2: axi_scoreboard.sv
- [ ] Complete TODO 3: axi_env.sv
- [ ] **Complete Checkpoint 7** - `docs/checkpoints/checkpoint_07.md`
- [ ] Compare answers with solutions

---

## 🎯 Current Focus: Start with axi_monitor.sv

Open `axi_monitor.sv` and complete TODO 1!

**Next Steps:**
1. Read the file and understand the structure
2. Fill in the TODOs
3. Compare with solution when done
4. Move to next file
