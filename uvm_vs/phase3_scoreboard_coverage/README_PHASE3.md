# Phase 3: Scoreboard & Coverage

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. ✅ Understand the role of a Scoreboard in UVM.
2. ✅ Implement a basic Scoreboard using UVM analysis ports and TLM FIFOs.
3. ✅ Understand Functional Coverage and why it's important.
4. ✅ Implement a Coverage collector using UVM subscribers.
5. ✅ Learn how to sample coverage based on transactions.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboard_coverage/
├── README_PHASE3.md             # This file
│
├── Scoreboard:
│   ├── axi_scoreboard.sv          # TODO 1-4: Implement scoreboard
│   ├── axi_scoreboard_solution.sv # Complete scoreboard solution
│
├── Coverage:
│   ├── axi_coverage.sv            # TODO 5-8: Implement coverage collector
│   └── axi_coverage_solution.sv   # Complete coverage solution
```

---

## 🎓 Learning Path

### **Step 1: Theory of Scoreboards**
- Read `../docs/concepts/02_scoreboard_basics.md`
- Understand analysis exports, TLM FIFOs, and comparison logic.

### **Step 2: Hands-on Scoreboard**
- Open `axi_scoreboard.sv`
- Complete TODOs 1-4.
- Compare with `axi_scoreboard_solution.sv`.

### **Step 3: Scoreboard Checkpoint**
- Complete **Checkpoint 7** - `../docs/checkpoints/checkpoint_07.md`

### **Step 4: Theory of Coverage**
- Read `../docs/concepts/03_coverage_concepts.md`
- Understand covergroups, coverpoints, bins, and cross coverage.

### **Step 5: Hands-on Coverage**
- Open `axi_coverage.sv`
- Complete TODOs 5-8.
- Compare with `axi_coverage_solution.sv`.

### **Step 6: Coverage Checkpoint**
- Complete **Checkpoint 8** - `../docs/checkpoints/checkpoint_08.md`

---

## 📝 TODO Checklist

### Phase 3A: Scoreboard
- [ ] Read theory: 02_scoreboard_basics.md
- [ ] Complete TODO 1-4: axi_scoreboard.sv
- [ ] **Complete Checkpoint 7** - [checkpoint_07.md](../docs/checkpoints/checkpoint_07.md)

### Phase 3B: Coverage
- [ ] Read theory: 03_coverage_concepts.md
- [ ] Complete TODO 5-8: axi_coverage.sv
- [ ] **Complete Checkpoint 8** - [checkpoint_08.md](../docs/checkpoints/checkpoint_08.md)

---

## 💡 Tips

1. **Analysis Ports** - Remember that scoreboards and coverage collectors are passive components. They receive data via analysis ports.
2. **TLM FIFOs** - Use `uvm_tlm_analysis_fifo` to decouple the speed of the monitor from the scoreboard's comparison logic.
3. **Coverage Bins** - Be specific with your coverage bins to ensure you're testing all meaningful scenarios, not just random noise.

---

**Ready? Open `../docs/concepts/02_scoreboard_basics.md` and let's begin! 🚀**
