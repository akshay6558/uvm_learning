# Concept 2: Scoreboard Basics

## What is a Scoreboard?

A **scoreboard** is a verification component that verifies the functional behavior of a Design Under Test (DUT).

It primarily checks if the actual output from the DUT matches the expected output, but can be tailored to verify any specific property.

### Key Characteristics:
1. It extends the `uvm_scoreboard` class (which is derived from `uvm_component`).
2. Because it is a `uvm_component`, it participates in the UVM build and run phases.
3. It uses TLM (Transaction Level Modeling) analysis ports/exports/FIFOs to receive transactions from monitors (e.g., input stimuli and output responses).
4. Unlike sequences or drivers, it is purely a passive verification component. It does not drive signals onto the DUT interface.

## How does it work?

A scoreboard generally acts as follows:
1. Receive input stimuli.
2. Determine what the DUT should output given the inputs (a "predictor" or "reference model" logic).
3. Receive the actual output from the DUT.
4. Compare the expected output with the actual output (the "comparator" logic).
5. If they match, increment a pass counter. If they don't, report a ``uvm_error`.

## Why `uvm_scoreboard` instead of a plain class?

- Automatic participation in phase mechanics (`build_phase`, `connect_phase`, `run_phase`).
- Integrated easily within an Environment (`uvm_env`).
- Designed specifically to sit as a sink for `uvm_analysis_port` broadcast messages.

## General Flow

```
Monitor (Active Agent) --- [Transaction] ---> Scoreboard (Predictor)
                                                   |
                                                   v
Monitor (Passive Agent) -- [Transaction] ---> Scoreboard (Comparator) <--> (Matches/Mismatches)
```

## Basic Structure

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(my_scoreboard)

  // TLM connections to receive data
  uvm_tlm_analysis_fifo #(my_transaction) in_fifo;
  uvm_tlm_analysis_fifo #(my_transaction) out_fifo;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    in_fifo  = new("in_fifo", this);
    out_fifo = new("out_fifo", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_transaction in_tx, out_tx;
    forever begin
      // Wait for data
      in_fifo.get(in_tx);
      out_fifo.get(out_tx);
      // Compare data
      if (in_tx.data != out_tx.data) begin
        `uvm_error("SCB_MISMATCH", $sformatf("Data mismatch! Expected: %h, Got: %h", in_tx.data, out_tx.data))
      end
    end
  endtask
endclass
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
