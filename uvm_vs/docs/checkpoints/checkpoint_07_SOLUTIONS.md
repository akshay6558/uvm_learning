# Checkpoint 7: Scoreboards & Data Integrity - SOLUTIONS

## Task 1: Understanding Scoreboards

### Question 1: What is the primary purpose of a scoreboard in UVM?
- **Answer:** To verify the functional correctness of the Design Under Test (DUT) by comparing actual output against expected output (acting as a predictor and comparator).

### Question 2: Which base class should a scoreboard extend?
- **Answer:** `uvm_scoreboard` (which itself extends `uvm_component`).

### Question 3: Why do scoreboards typically use `uvm_tlm_analysis_fifo` instead of receiving transactions directly from the `analysis_export` via a `write()` function?
- **Answer:** Using a FIFO decouples the monitor from the scoreboard. The monitor can push (`write`) transactions quickly without waiting for the scoreboard's checking logic. The scoreboard can pull (`get`) transactions at its own pace.

---

## Task 2: Implementing a Scoreboard

### Your Implementation Idea (Solution):

```systemverilog
class my_axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(my_axi_scoreboard)

  // Declare two TLM analysis FIFOs
  uvm_tlm_analysis_fifo #(axi_seq_item) master_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) slave_fifo;

  // Declare an associative array to act as reference memory
  bit [31:0] ref_memory [bit [31:0]];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Create the FIFOs
    master_fifo = new("master_fifo", this);
    slave_fifo = new("slave_fifo", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item master_tx, slave_tx;

    fork
      // Thread 1: Process Master (Writes)
      forever begin
        master_fifo.get(master_tx);
        if (master_tx.write_enable == 1) begin
          ref_memory[master_tx.addr] = master_tx.data;
          `uvm_info("SCB_WRITE", $sformatf("Stored Write: Addr=%0h, Data=%0h", master_tx.addr, master_tx.data), UVM_MEDIUM)
        end
      end

      // Thread 2: Process Slave (Reads)
      forever begin
        slave_fifo.get(slave_tx);
        if (slave_tx.write_enable == 0) begin
          if (ref_memory.exists(slave_tx.addr)) begin
            if (ref_memory[slave_tx.addr] == slave_tx.rdata) begin
               `uvm_info("SCB_MATCH", $sformatf("MATCH: Addr=%0h, Data=%0h", slave_tx.addr, slave_tx.rdata), UVM_MEDIUM)
            end else begin
               `uvm_error("SCB_MISMATCH", $sformatf("MISMATCH: Addr=%0h, Expected=%0h, Actual=%0h",
                          slave_tx.addr, ref_memory[slave_tx.addr], slave_tx.rdata))
            end
          end else begin
            `uvm_error("SCB_UNINITIALIZED", $sformatf("Read from uninitialized address: %0h", slave_tx.addr))
          end
        end
      end
    join
  endtask
endclass
```

---

## Questions to Answer:

### 1. **In your reference memory associative array, what should you do if a read arrives for an address that was never written to?**
- **Answer:** You should check if the key exists using the `.exists(addr)` method. If it doesn't, flag a ``uvm_error` indicating a read from an uninitialized address.

### 2. **Why do we use a `fork/join` block in the scoreboard's run phase?**
- **Answer:** Because the master and slave monitors might send transactions independently and simultaneously. `fork/join` allows two parallel infinite (`forever`) loops to process the incoming write and read streams without blocking each other.

### 3. **What UVM macro should you use if the data mismatches?**
- **Answer:** ``uvm_error` to flag a failure but allow the test to continue, or ``uvm_fatal` to immediately stop simulation.

### 4. **How are the FIFOs connected to the monitors in the `connect_phase` of the environment? Provide a pseudo-code example.**
- **Answer:**
```systemverilog
function void connect_phase(uvm_phase phase);
  master_agent.monitor.ap.connect(scoreboard.master_fifo.analysis_export);
  slave_agent.monitor.ap.connect(scoreboard.slave_fifo.analysis_export);
endfunction
```

---

## Task 3: Execution and Synchronization

### Question:
**Does your scoreboard implementation using the associative array handle this correctly? Why or why not?**
- **Answer:** Yes, it handles out-of-order reads correctly, *provided the writes happened first*. The associative array stores data by address, independent of the order it was written. As long as the data is in the array before the read transaction arrives at the scoreboard, the comparison will succeed regardless of the order the read responses arrive.

---

## Verification Questions:

### 1. **Draw the component hierarchy including the Scoreboard and its connections:**
- **Answer:**
```
Test
 └── Environment
      ├── Master Agent -> Monitor -> ap
      ├── Slave Agent -> Monitor -> ap
      └── Scoreboard
           ├── master_fifo.analysis_export
           └── slave_fifo.analysis_export
```

### 2. **What phase do you create the FIFOs in?**
- **Answer:** `build_phase`

### 3. **What phase do you connect the FIFOs in?**
- **Answer:** `connect_phase`

### 4. **What phase does the comparison logic run in?**
- **Answer:** `run_phase`

---

## Challenge:

### Solution:
```systemverilog
  int num_matches = 0;
  int num_mismatches = 0;

  // Inside the run phase comparison logic:
  // if (match) num_matches++;
  // else num_mismatches++;

  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info("SCB_REPORT", "---------------------------------------", UVM_NONE)
    `uvm_info("SCB_REPORT", "          SCOREBOARD SUMMARY           ", UVM_NONE)
    `uvm_info("SCB_REPORT", "---------------------------------------", UVM_NONE)
    `uvm_info("SCB_REPORT", $sformatf(" Total Matches:    %0d", num_matches), UVM_NONE)
    `uvm_info("SCB_REPORT", $sformatf(" Total Mismatches: %0d", num_mismatches), UVM_NONE)
    `uvm_info("SCB_REPORT", "---------------------------------------", UVM_NONE)

    if (num_mismatches > 0)
      `uvm_error("TEST_FAILED", "Test failed due to data mismatches!")
    else
      `uvm_info("TEST_PASSED", "All data matched successfully!", UVM_NONE)
  endfunction
```
