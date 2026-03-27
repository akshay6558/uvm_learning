# Checkpoint 7: Scoreboards & Data Integrity

## Task 1: Understanding Scoreboards

### Question 1: What is the primary purpose of a scoreboard in UVM?
- Your answer:

### Question 2: Which base class should a scoreboard extend?
- Your answer:

### Question 3: Why do scoreboards typically use `uvm_tlm_analysis_fifo` instead of receiving transactions directly from the `analysis_export` via a `write()` function?
- Your answer:

---

## Task 2: Implementing a Scoreboard

### Requirement:
You have a master agent that sends writes and reads to an AXI slave. You need a scoreboard that:
1. Buffers all WRITE transactions (the expected data).
2. Buffers all READ transactions (the actual data).
3. Compares the read data against the write data for the corresponding address.

### Your Implementation Idea:

```systemverilog
class my_axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(my_axi_scoreboard)

  // TODO: Declare two TLM analysis FIFOs (one for master/writes, one for slave/reads)


  // TODO: Declare an associative array to act as your reference memory
  // Hint: address (32-bit) -> data (32-bit)


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO: Create the FIFOs

  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item master_tx, slave_tx;

    // We need to run two parallel threads:
    // 1. One to process incoming writes and update our reference memory
    // 2. One to process incoming reads and compare against our reference memory
    fork
      // Thread 1: Process Writes
      forever begin
        // TODO: Get from master FIFO

        // TODO: If it's a write operation, store the data in our associative array

      end

      // Thread 2: Process Reads
      forever begin
        // TODO: Get from slave FIFO

        // TODO: If it's a read operation, compare the data

      end
    join
  endtask
endclass
```

---

## Questions to Answer:

### 1. **In your reference memory associative array, what should you do if a read arrives for an address that was never written to?**
- Your answer:

### 2. **Why do we use a `fork/join` block in the scoreboard's run phase?**
- Your answer:

### 3. **What UVM macro should you use if the data mismatches?**
- Your answer:

### 4. **How are the FIFOs connected to the monitors in the `connect_phase` of the environment? Provide a pseudo-code example.**
- Your answer:

---

## Task 3: Execution and Synchronization

### Scenario 1: Out-of-Order Execution

**Requirement:** The master writes to Address A, then Address B. However, the slave responds to the read for Address B *before* Address A due to AXI's out-of-order capability.

### Question:
**Does your scoreboard implementation using the associative array handle this correctly? Why or why not?**
- Your answer:

---

## Verification Questions:

### 1. **Draw the component hierarchy including the Scoreboard and its connections:**

```
Test
 └── Environment
      ├── Master Agent -> Monitor -> ap
      ├── Slave Agent -> Monitor -> ap
      └── Scoreboard
           ├── ?
           └── ?
```

### 2. **What phase do you create the FIFOs in?**
- Your answer:

### 3. **What phase do you connect the FIFOs in?**
- Your answer:

### 4. **What phase does the comparison logic run in?**
- Your answer:

---

## Challenge:

Implement a feature in your scoreboard that tracks how many total matches and mismatches occurred, and prints a final summary table in the `report_phase`.

```systemverilog
  int num_matches = 0;
  int num_mismatches = 0;

  function void report_phase(uvm_phase phase);
    // YOUR IMPLEMENTATION


  endfunction
```
