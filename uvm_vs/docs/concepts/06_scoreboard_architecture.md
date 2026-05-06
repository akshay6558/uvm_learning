# Concept 3: Scoreboard Architecture

## What is a Scoreboard?
The Scoreboard is the ultimate judge in your verification environment. It verifies that the Device Under Test (DUT) behaved correctly by comparing the actual outputs against expected outputs.

## Standard Architecture
A robust UVM Scoreboard generally separates the logic into two parts:
1. **Predictor (Reference Model):** Determines what the DUT *should* do.
2. **Comparator (Scoreboard core):** Checks if the DUT *actually did* what it was supposed to do.

---

## 1. The Predictor
The Predictor listens to the stimulus going *into* the DUT, calculates the expected result, and sends that expected result to the comparator.

- Often implemented as a `uvm_subscriber`.
- Receives input transactions from the active Agent's monitor.
- Generates "expected" output transactions.

```systemverilog
class my_predictor extends uvm_subscriber#(input_item);
  // Port to send EXPECTED results to the comparator
  uvm_analysis_port#(output_item) expected_ap;

  function void write(input_item t);
    output_item expected = new();
    // ... logic to model DUT behavior ...
    expected_ap.write(expected); // Send to comparator
  endfunction
endclass
```

---

## 2. The Comparator (Scoreboard)
The Comparator needs to receive transactions from two different sources:
1. **Expected** transactions from the Predictor.
2. **Actual** transactions from the passive (output) Agent's monitor.

Because a standard `uvm_subscriber` only has ONE `analysis_export` and ONE `write()` function, we cannot easily use it when we need to listen to two different streams of data.

### The Solution: `uvm_tlm_analysis_fifo`
Instead of implementing `write()`, the Scoreboard uses TLM FIFOs.
A `uvm_tlm_analysis_fifo` acts like a bucket. The monitor/predictor pours transactions in, and the scoreboard pulls them out when it's ready.

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  // Two FIFOs: one for expected, one for actual
  uvm_tlm_analysis_fifo#(output_item) exp_fifo;
  uvm_tlm_analysis_fifo#(output_item) act_fifo;

  function void build_phase(uvm_phase phase);
    exp_fifo = new("exp_fifo", this);
    act_fifo = new("act_fifo", this);
  endfunction

  task run_phase(uvm_phase phase);
    output_item exp_tx, act_tx;
    forever begin
      // Pull one transaction from each FIFO (blocks until both are available)
      exp_fifo.get(exp_tx);
      act_fifo.get(act_tx);

      // Compare them!
      if (!exp_tx.compare(act_tx)) begin
        uvm_error("SCB", "Mismatch detected!")
      end
    end
  endtask
endclass
```

### Connection in the Env
```systemverilog
function void connect_phase(uvm_phase phase);
  // 1. Input monitor -> Predictor
  in_agent.monitor.ap.connect(predictor.analysis_export);

  // 2. Predictor -> Scoreboard's Expected FIFO
  predictor.expected_ap.connect(scoreboard.exp_fifo.analysis_export);

  // 3. Output monitor -> Scoreboard's Actual FIFO
  out_agent.monitor.ap.connect(scoreboard.act_fifo.analysis_export);
endfunction
```