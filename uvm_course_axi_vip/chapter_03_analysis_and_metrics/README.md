# Chapter 3: Analysis & Metrics

## 🎯 Goal
Prove that the DUT works correctly using Scoreboards and Reference Models, and measure how thoroughly you tested it using Functional Coverage.

## 📖 Theory

### 1. The Scoreboard
The Scoreboard is the ultimate judge in your testbench. It receives transactions from the Monitor(s) via Analysis Ports, predicts what the output *should* be (Reference Model), and compares that prediction against the actual output from the DUT.

**Typical Flow:**
1. Monitor observes a Master initiating a "Write" -> sends to Scoreboard.
2. Scoreboard updates its internal Reference Model (e.g., an associative array acting as a memory).
3. Monitor observes a Master initiating a "Read" -> sends to Scoreboard.
4. Scoreboard looks up the expected data in its Reference Model.
5. Scoreboard compares the expected data with the actual data returning from the DUT.
6. If they mismatch, the Scoreboard throws a `uvm_error`.

### 2. Analysis FIFOs (`uvm_tlm_analysis_fifo`)
Analysis Ports (`uvm_analysis_port`) use a broadcast mechanism (`write()`). This function is a non-blocking `void` function.
If your Scoreboard needs to process items systematically (e.g., pulling an item, doing complex math, then waiting for another item), it uses a `uvm_tlm_analysis_fifo`.
The Monitor writes to the Scoreboard's Export, which pushes the item into the FIFO. A `run_phase` thread in the Scoreboard then uses the blocking `get()` method to pull items out of the FIFO one by one.

### 3. Functional Coverage
Code Coverage (line, branch, toggle) tells you if the RTL executed. It does *not* tell you if you verified the features. (You could run one transaction that hits 100% lines but misses 99% of combinations).

**Functional Coverage** measures whether specific features and corner cases were tested.
* **Covergroups:** A container for coverage definitions.
* **Coverpoints:** Specific variables to measure (e.g., `addr`, `write_enable`).
* **Bins:** The specific values or ranges you care about (e.g., "Address was 0x0000", "Address was 0xFFFF", "Burst length was 16").
* **Cross Coverage:** Measuring the intersection of two coverpoints (e.g., "Did we test Burst Length 16 WHILE the Address was 0xFFFF?").

Coverage collectors usually sit alongside the Scoreboard and also receive transactions from the Monitor.

---

## 🚦 Checkpoints
Test your understanding before diving into the code.
Open `checkpoints.md` and answer the questions. Check your answers in `checkpoints_solutions.md`.

---

## 💻 Practice
Navigate to the `practice/` directory.

### Your Tasks:
1. **`axi_scoreboard.sv`**: Implement a scoreboard that uses a `uvm_tlm_analysis_fifo`, retrieves transactions in a `run_phase`, updates an internal associative array on Writes, and compares data on Reads. Add a `check_phase` to ensure no outstanding transactions are left.
2. **`axi_coverage.sv`**: Implement a UVM coverage collector component with a SystemVerilog `covergroup` that measures if we tested both Read/Write operations and crossed them with address ranges.

*Look for the `// TODO` comments in the code.*

Compare your implementation with the reference code in the `solutions/` directory!