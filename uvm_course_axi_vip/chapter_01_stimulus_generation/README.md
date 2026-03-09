# Chapter 1: Advanced Stimulus Generation

## 🎯 Goal
Master sequence generation, control flow, and multi-sequencer coordination using Virtual Sequences. This chapter transitions you from basic loops to powerful, reactive, and configurable stimulus generation.

## 📖 Theory

### 1. The Anatomy of a Sequence
In standard SystemVerilog, stimulus is often just a `task` with `#delays` and `initial` blocks. In UVM, stimulus is object-oriented. A `uvm_sequence` generates `uvm_sequence_item` objects.

The sequence flow:
1. `start_item(req)`: Requests permission from the Sequencer to send an item.
2. `req.randomize()`: Generates random data for the transaction.
3. `finish_item(req)`: Sends the randomized item to the Driver and blocks until the driver finishes sending it to the DUT.
4. `get_response(rsp)` (Optional): Receives data back from the driver (e.g., read data).

### 2. Complex Sequence Control
Generating a single transaction is easy. UVM shines when controlling complex flows:
* **Macros:** `uvm_do`, `uvm_do_with` (deprecated but common), vs. manual `start_item`/`finish_item`.
* **Weighted Randomization:** Controlling the ratio of reads vs. writes using `dist` constraints.
* **Nested Sequences:** A sequence that calls other sequences to build up complex scenarios (e.g., an Initialization Sequence followed by a Burst Sequence).

### 3. Virtual Sequences
A standard sequence runs on a specific sequencer attached to a specific driver. What if you need to coordinate traffic across *multiple* interfaces? (e.g., Configuring registers via APB, then sending data via AXI).

**Virtual Sequences** do not generate data themselves. They act as "orchestrators":
1. They hold handles to multiple lower-level sequencers.
2. They start specific child sequences on those lower-level sequencers.
3. They control the timing and interleaving of multi-agent traffic.

Virtual Sequences do not run on a physical sequencer. They are started with `.start(null)`.

---

## 🚦 Checkpoints
Test your understanding before diving into the code.
Open `checkpoints.md` and answer the questions. Check your answers in `checkpoints_solutions.md`.

---

## 💻 Practice
Navigate to the `practice/` directory.

### Your Tasks:
1. **`axi_complex_seq.sv`**: Implement a sequence that randomly mixes reads and writes using a constrained random variable to control the ratio.
2. **`axi_virtual_seq.sv`**: Implement a virtual sequence that orchestrates two different AXI agents. First, run a write sequence on Agent A, then run a read sequence on Agent B.

*Look for the `// TODO` comments in the code.*

Compare your implementation with the reference code in the `solutions/` directory!