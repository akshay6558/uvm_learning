# Concept 3: Scoreboards & Functional Coverage

## UVM Scoreboard

A Scoreboard is responsible for verifying the functional correctness of the Design Under Test (DUT).

### Main Roles:
1. **Predictor**: Models the expected behavior of the DUT. Takes stimulus from the input monitor and calculates what the output should be.
2. **Comparator**: Compares the expected output (from the Predictor) against the actual output (from the output monitor).
3. **Reporter**: Logs passes, fails, and discrepancies using UVM reporting mechanisms (`uvm_info`, `uvm_error`).

### Basic Structure

A typical UVM Scoreboard receives data from two sources:
- **Expected Data Stream (Input):** Transactions from the Master/Driver monitor.
- **Actual Data Stream (Output):** Transactions from the Slave/Responder monitor.

It compares these streams using TLM FIFOs or built-in analysis imp ports.

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  uvm_tlm_analysis_fifo #(my_transaction) exp_fifo;
  uvm_tlm_analysis_fifo #(my_transaction) act_fifo;

  // Build Phase: Create FIFOs
  // Connect Phase: Usually done in Environment

  virtual task run_phase(uvm_phase phase);
    my_transaction exp_tr, act_tr;
    forever begin
      // Wait for both expected and actual data
      exp_fifo.get(exp_tr); // Blocks until expected data arrives
      act_fifo.get(act_tr); // Blocks until actual data arrives

      // Compare
      if (exp_tr.compare(act_tr)) begin
        `uvm_info("SCOREBOARD", "Match!", UVM_LOW)
      end else begin
        `uvm_error("SCOREBOARD", "Mismatch!")
      end
    end
  endtask
endclass
```

## Functional Coverage

Functional coverage measures *what functionality has been exercised* during simulation, ensuring your testbench covers all defined scenarios, modes, and corner cases. It's different from code coverage (which checks if every line of RTL was executed).

### Key Concepts:
1. **Covergroup**: A container for coverage definitions (coverpoints and crosses). Usually defined inside a class (like a subscriber or monitor) and instantiated.
2. **Coverpoint**: Defines a specific variable or expression to measure coverage against.
3. **Bins**: Specific values or ranges of values to track for a coverpoint.
4. **Cross Coverage**: Measures the combinations of two or more coverpoints.
5. **Sample()**: The method called to trigger the covergroup to evaluate the current values and update coverage statistics.

### Basic Structure

Coverage is typically implemented in a `uvm_subscriber` or a custom component that receives transactions via a TLM analysis port.

```systemverilog
class my_coverage extends uvm_subscriber #(my_transaction);
  `uvm_component_utils(my_coverage)

  my_transaction cov_tr;

  // Define Covergroup
  covergroup my_cg;
    option.per_instance = 1;

    // Coverpoint for a variable
    cp_addr: coverpoint cov_tr.addr {
      bins low_addr  = {[0:31]};
      bins mid_addr  = {[32:63]};
      bins high_addr = {[64:127]};
    }

    // Coverpoint with specific values
    cp_type: coverpoint cov_tr.op_type {
      bins read  = {0};
      bins write = {1};
    }

    // Cross coverage
    cross_addr_type: cross cp_addr, cp_type;
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    my_cg = new(); // Instantiate covergroup
  endfunction

  // The 'write' function implemented by uvm_subscriber
  virtual function void write(my_transaction t);
    cov_tr = t; // Store transaction for coverage
    my_cg.sample(); // Trigger coverage evaluation
  endfunction
endclass
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
