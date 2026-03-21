# Phase 3: AXI Burst Transactions and Scoreboards

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. Understand AXI burst types (FIXED, INCR, WRAP) and their behavior.
2. Generate burst transactions using UVM sequences.
3. Understand the role of Scoreboards in UVM.
4. Implement a memory scoreboard to verify write-read-back operations.
5. Learn how to use UVM Analysis Ports to connect Monitors to Scoreboards.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards_and_bursts/
├── README_PHASE3.md             # This file
│
├── Burst Sequences:
│   ├── axi_burst_seq.sv         # TODO 1: Generate Burst Transactions
│   ├── axi_burst_seq_SOLUTION.sv# Completed Solution for Reference
│
├── Scoreboard:
│   ├── axi_scoreboard.sv        # TODO 2: Implement Scoreboard Logic
│   └── axi_scoreboard_SOLUTION.sv# Completed Solution for Reference
```

---

## 🎓 Learning Path

### **Step 1: AXI Burst Theory**
- Read `../docs/concepts/05_burst_transactions.md`
- Understand how burst parameters affect transaction addresses and beats.

### **Step 2: Generate Burst Traffic**
- Complete `axi_burst_seq.sv`
- Practice generating INCR and WRAP bursts.

### **Step 3: Scoreboard Theory**
- Read `../docs/concepts/06_scoreboards_and_analysis.md`
- Understand how monitors pass data to scoreboards via analysis ports.

### **Step 4: Implement Memory Scoreboard**
- Complete `axi_scoreboard.sv`
- Implement write storage and read checking logic.

---

## 📝 TODO Checklist

- [ ] Read `05_burst_transactions.md`
- [ ] Complete TODO 1: axi_burst_seq.sv
- [ ] **Complete Checkpoint 7** - [checkpoint_07.md](../docs/checkpoints/checkpoint_07.md)
- [ ] Read `06_scoreboards_and_analysis.md`
- [ ] Complete TODO 2: axi_scoreboard.sv
- [ ] **Complete Checkpoint 8** - [checkpoint_08.md](../docs/checkpoints/checkpoint_08.md)

---

## 💡 Tips

1. **Draw Memory Maps** - Visualize how burst addresses increment.
2. **Analysis Ports** - Remember they are 1-to-many non-blocking broadcasts.
3. **Scoreboard Architecture** - Separate write prediction from read checking.

---

**Ready? Open `../docs/concepts/05_burst_transactions.md` and let's begin! 🚀**
