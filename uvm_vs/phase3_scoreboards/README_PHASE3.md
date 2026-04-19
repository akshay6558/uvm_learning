# Phase 3: Scoreboards & Configuration

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. ✅ Understand the role and structure of a UVM Scoreboard.
2. ✅ Implement reference models to predict expected behavior.
3. ✅ Use Analysis Ports (`uvm_analysis_imp`) to receive transactions from monitors.
4. ✅ Compare expected vs. actual transactions and report results.
5. ✅ Master `uvm_config_db` for passing configurations and virtual interfaces.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md             # This file
│
├── Scoreboard Implementation:
│   ├── axi_scoreboard.sv        # TODO 1-4: Implement scoreboard logic
│   └── axi_scoreboard_SOLUTIONS.sv # Reference solution
│
└── Configuration & Environment:
    ├── multi_agent_env.sv       # TODO 5-6: Setup config_db
    └── multi_agent_env_SOLUTIONS.sv # Reference solution
```

---

## 🎓 Learning Path

### **Step 1: Scoreboard Basics**
- Study `02_scoreboards.md` in concepts.
- Learn about `uvm_analysis_imp` and `write()` methods.
- Understand how to build a predictor/reference model.

### **Step 2: Scoreboard Implementation**
- Complete TODOs 1-4 in `axi_scoreboard.sv`.
- Implement `write_master` and `write_slave` functions.
- Create a memory model to track written data and verify reads.

### **Step 3: UVM Configuration Database**
- Study `03_uvm_config_db.md` in concepts.
- Learn how to `set()` and `get()` configuration objects.
- Understand the hierarchical string path mechanism.

### **Step 4: Environment Updates**
- Complete TODOs 5-6 in `multi_agent_env.sv`.
- Pass virtual interfaces and configuration objects to agents using `uvm_config_db`.

---

## 🔑 Key Concepts

### **The Scoreboard Loop**
1. **Receive:** Get transaction from Master Monitor.
2. **Predict:** Update internal reference model (e.g., a memory array).
3. **Receive:** Get transaction from Slave Monitor.
4. **Compare:** Check if Slave transaction matches predicted state.
5. **Report:** `uvm_info` (Pass) or `uvm_error` (Fail).

### **uvm_config_db Basics**

```systemverilog
// SETting a value (usually from test or top)
uvm_config_db#(virtual axi_if)::set(this, "env.agent.*", "vif", my_vif);

// GETting a value (inside a component)
if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", m_vif))
  `uvm_fatal("NOVIF", "Virtual interface not found!")
```

---

## 📝 TODO Checklist

- [ ] Read `02_scoreboards.md`
- [ ] Complete `axi_scoreboard.sv` (TODO 1-4)
- [ ] **Complete Checkpoint 7**
- [ ] Read `03_uvm_config_db.md`
- [ ] Complete `multi_agent_env.sv` (TODO 5-6)
- [ ] **Complete Checkpoint 8**

---

**Ready? Let's dive into scoreboards! 🚀**
