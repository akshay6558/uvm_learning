# Phase 3: UVM Components & Configuration

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. ✅ Understand the difference between `uvm_component` and `uvm_object`
2. ✅ Master `uvm_config_db` for passing configurations
3. ✅ Implement a proper `uvm_monitor` with analysis ports
4. ✅ Build a complete `uvm_agent` with active/passive configuration
5. ✅ Understand the differences between `m_sequencer` and `p_sequencer`

---

## 📁 Phase 3 File Structure

```
phase3_uvm_components/
├── README_PHASE3.md                  # This file
│
├── Configuration:
│   ├── axi_env_config.sv             # TODO 1: Config object
│   └── axi_env_config_SOLUTIONS.sv
│
├── Components:
│   ├── axi_monitor.sv                # TODO 2: Monitor implementation
│   ├── axi_monitor_SOLUTIONS.sv
│   ├── axi_agent.sv                  # TODO 3: Agent implementation
│   └── axi_agent_SOLUTIONS.sv
│
└── Sequencer Advanced:
    ├── p_sequencer_example.sv        # TODO 4: m_sequencer vs p_sequencer
    └── p_sequencer_example_SOLUTIONS.sv
```

---

## 🎓 Learning Path

### **Step 1: Configuration DB**
- Read `03_config_db.md`
- Complete `axi_env_config.sv`
- Understand how to set/get virtual interfaces and configuration objects

### **Step 2: Monitors & Agents**
- Read `04_monitors_and_agents.md`
- Complete `axi_monitor.sv`
- Complete `axi_agent.sv`
- Learn how active/passive mode works

### **Step 3: Sequencer Deep Dive**
- Read `05_sequencer_types.md`
- Complete `p_sequencer_example.sv`
- Master the `uvm_declare_p_sequencer` macro

---

## 📝 TODO Checklist

- [ ] Complete TODO 1: `axi_env_config.sv`
- [ ] Complete TODO 2: `axi_monitor.sv`
- [ ] Complete TODO 3: `axi_agent.sv`
- [ ] **Complete Checkpoint 7** - `checkpoint_07.md`
- [ ] Complete TODO 4: `p_sequencer_example.sv`
- [ ] **Complete Checkpoint 8** - `checkpoint_08.md`

---

## 💡 Tips

1. **Config DB is hierarchical** - Always check the context string (`"*"`, `this`, etc.)
2. **Components are static** - They exist for the entire simulation
3. **m_sequencer is generic** - It needs casting to access custom fields
4. **p_sequencer is specific** - It gives direct access to custom fields

Let's begin by reading `02_uvm_components_overview.md`!
