# Phase 2: Advanced Sequences & Multi-Agent Coordination

## 🎯 Learning Objectives

By the end of Phase 2, you will:
1. ✅ Create read sequences and mixed read/write sequences
2. ✅ Build a slave agent (responds to master transactions)
3. ✅ Understand active vs passive agents
4. ✅ Master virtual sequences (coordinate multiple sequencers)
5. ✅ Implement multi-agent synchronization
6. ✅ Build SoC-level test scenarios

---

## 📁 Phase 2 File Structure

```
phase2_advanced/
├── README_PHASE2.md             # This file
│
├── Master-side sequences:
│   ├── axi_read_seq.sv          # TODO 1: Read sequence
│   ├── axi_mixed_seq.sv         # TODO 2: Mixed R/W sequence
│   └── axi_burst_seq.sv         # TODO 3: Burst transactions
│
├── Slave-side components:
│   ├── axi_slave_seq_item.sv    # Slave transaction
│   ├── axi_slave_sequencer.sv   # Slave sequencer
│   ├── axi_slave_seq.sv         # TODO 4: Slave response sequence
│   ├── axi_slave_driver.sv      # TODO 5: Slave driver
│   └── axi_slave_agent.sv       # Slave agent
│
├── Virtual sequence:
│   └── axi_virtual_seq.sv       # TODO 6: Coordinate multiple agents
│
└── Integration:
    ├── multi_agent_env.sv       # Environment with master + slaves
    └── multi_agent_test.sv      # Complete test
```

---

## 🎓 Learning Path

### **Step 1: Master-Side Sequences** (Read operations)
- Complete `axi_read_seq.sv`
- Understand read vs write differences
- Practice response handling for reads

### **Step 2: Mixed Sequences** (Read + Write)
- Complete `axi_mixed_seq.sv`
- Learn sequence composition
- Practice traffic patterns

### **Step 3: Slave Agent** (Responding to master)
- Understand slave sequence item
- Complete `axi_slave_seq.sv`
- Complete `axi_slave_driver.sv`
- Learn reactive sequences

### **Step 4: Virtual Sequences** (Multi-agent coordination)
- Complete `axi_virtual_seq.sv`
- Master sequencer handle management
- Learn synchronization techniques

### **Step 5: Integration** (Put it all together)
- Study `multi_agent_env.sv`
- Study `multi_agent_test.sv`
- Run complete system test

---

## 🔑 Key Concepts

### **Active vs Passive Agents**

```systemverilog
// Active Agent (drives stimulus)
class axi_master_agent extends uvm_agent;
  axi_driver    driver;     // ← Drives signals
  axi_sequencer sequencer;  // ← Routes sequences
  axi_monitor   monitor;    // ← Observes
  
  // is_active = UVM_ACTIVE
endclass

// Passive Agent (only observes)
class axi_monitor_agent extends uvm_agent;
  // NO driver, NO sequencer
  axi_monitor   monitor;    // ← Only observes
  
  // is_active = UVM_PASSIVE
endclass
```

### **Virtual Sequence Pattern**

```systemverilog
class my_virtual_seq extends uvm_sequence;
  // Handles to sequencers
  axi_sequencer master_seqr;
  axi_slave_sequencer slave1_seqr;
  axi_slave_sequencer slave2_seqr;
  
  virtual task body();
    // Start sequences on different sequencers
    fork
      master_seq.start(master_seqr);
      slave1_seq.start(slave1_seqr);
      slave2_seq.start(slave2_seqr);
    join
  endtask
endclass
```

### **Reactive Sequences (Slave)**

```systemverilog
// Slave waits for master request, then responds
class slave_response_seq extends uvm_sequence;
  virtual task body();
    forever begin
      // Wait for master request
      // Generate appropriate response
      // Send response
    end
  endtask
endclass
```

---

## 📝 TODO Checklist

### Phase 2A: Master Sequences
- [ ] Complete TODO 1: axi_read_seq.sv
- [ ] Complete TODO 2: axi_mixed_seq.sv
- [ ] Complete TODO 3-5: axi_mixed_seq.sv (write-read-back)
- [ ] **Complete Checkpoint 4** - [checkpoint_04.md](../docs/checkpoints/checkpoint_04.md)
- [ ] Test master sequences independently

### Phase 2B: Slave Components
- [ ] Study axi_slave_seq_item.sv
- [ ] Complete TODO 4: axi_slave_seq.sv
- [ ] Complete TODO 5: axi_slave_driver.sv
- [ ] **Complete Checkpoint 5** - [checkpoint_05.md](../docs/checkpoints/checkpoint_05.md)
- [ ] Test slave agent with simple master

### Phase 2C: Virtual Sequences
- [ ] Complete TODO 6-7: axi_virtual_seq.sv
- [ ] Complete TODO 8: axi_virtual_seq.sv (challenge)
- [ ] **Complete Checkpoint 6** - [checkpoint_06.md](../docs/checkpoints/checkpoint_06.md)
- [ ] Understand sequencer handle passing
- [ ] Test multi-agent coordination

### Phase 2D: Integration
- [ ] Study multi_agent_env.sv
- [ ] Study multi_agent_test.sv
- [ ] Run complete system test
- [ ] Review all Phase 2 checkpoint solutions

---

## 🎯 Current Focus: Start with axi_read_seq.sv

Open [axi_read_seq.sv](axi_read_seq.sv) and complete TODO 1!

**Next Steps:**
1. Read the file and understand the structure
2. Fill in the TODOs
3. Compare with solution when done
4. Move to next file

---

## 💡 Tips

1. **Start simple** - Master sequences first, then slave
2. **Test incrementally** - Don't wait to test everything at once
3. **Use logs** - Add `uvm_info` to understand flow
4. **Draw diagrams** - Visualize agent connections
5. **Ask questions** - Don't hesitate to ask for clarification

---

## 📚 Reference

- Phase 1 files in `../phase1_foundation/`
- UVM Cookbook: `../6_UVM_Cookbook.pdf`
- Complete example: `../phase1_foundation/complete_example_with_response.sv`

---

**Ready? Open axi_read_seq.sv and let's begin! 🚀**
