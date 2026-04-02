# Phase 3: Scoreboards and TLM

## 🎯 Learning Objectives

By the end of Phase 3, you will:
1. Understand Transaction Level Modeling (TLM) interfaces.
2. Master analysis ports and analysis exports.
3. Build a UVM Scoreboard.
4. Predict expected behavior and compare it with actual DUT responses.
5. Practice isolating components using TLM.

---

## 📁 Phase 3 File Structure

```
phase3_scoreboards/
├── README_PHASE3.md                  # This file
│
├── Components:
│   ├── axi_scoreboard.sv             # TODO 1-4: Implement scoreboard analysis ports and checks
│   └── axi_scoreboard_SOLUTIONS.sv   # Completed solution for reference
```

---

## 🎓 Learning Path

### **Step 1: TLM Basics & Analysis Ports**
- Study `docs/concepts/02_tlm_and_scoreboards.md`
- Understand how monitors broadcast data to scoreboards without direct connections.

### **Step 2: Scoreboard Implementation**
- Open `axi_scoreboard.sv`
- Implement the `uvm_analysis_imp` ports.
- Write the `write_master` and `write_slave` functions.
- Create checking/prediction logic for AXI read and write transactions.

### **Step 3: Verification**
- Complete **Checkpoint 7** to test your knowledge of scoreboards and TLM.

---

## 🔑 Key Concepts

### **TLM Analysis Ports**
- `uvm_analysis_port`: Used by monitors to *broadcast* transactions (like a megaphone).
- `uvm_analysis_export` / `uvm_analysis_imp`: Used by scoreboards/subscribers to *receive* transactions (like listening ears).
- Unlike `get/put` ports, analysis ports never block. If no one is listening, the transaction is just dropped.

### **Scoreboard Prediction**
1. **Receive Stimulus:** Get the master request (addr, wdata).
2. **Predict:** Determine what the DUT *should* do (e.g., store data in an internal memory model).
3. **Receive Response:** Get the slave response (rdata, resp).
4. **Compare:** Check if the actual response matches the predicted response.

---

## 📝 TODO Checklist

- [ ] Read `02_tlm_and_scoreboards.md`
- [ ] Complete TODO 1-4 in `axi_scoreboard.sv`
- [ ] Complete Checkpoint 7: `checkpoint_07.md`
