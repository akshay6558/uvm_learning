# Concept 6: Scoreboards and Predictors

## Predictor (Reference Model)
A Predictor acts as a golden reference model for the DUT (Device Under Test).
- It receives the exact same inputs (stimulus) as the DUT.
- It models the expected behavior of the DUT, often at a higher level of abstraction (e.g., keeping an associative array to model a memory).
- It generates "Expected" transactions and sends them out its own analysis port.

```systemverilog
class axi_predictor extends uvm_subscriber #(axi_seq_item);
  // Memory model
  bit [31:0] memory [int];

  // Port to send expected transactions to the scoreboard
  uvm_analysis_port #(axi_seq_item) pred_port;

  virtual function void write(axi_seq_item t);
    axi_seq_item expected = axi_seq_item::type_id::create("expected");
    expected.copy(t); // Copy the stimulus

    // Predict the response based on the request type
    if (t.write_enable) begin
        memory[t.addr] = t.wdata; // Update our model
        expected.bresp = 2'b00;   // Predict OKAY response
    end else begin
        expected.rdata = memory.exists(t.addr) ? memory[t.addr] : 32'h0;
        expected.rresp = 2'b00;
    end

    // Send to scoreboard
    pred_port.write(expected);
  endfunction
endclass
```

## Scoreboard
The Scoreboard is responsible for verifying that the DUT's output matches the expected output.
- It receives "Expected" transactions from the Predictor.
- It receives "Actual" transactions from the Monitor (observing the DUT's output).
- It compares the two transactions.

Usually, the Scoreboard uses FIFOs to store incoming transactions and a `run_phase` loop to `get()` items from the FIFOs and compare them.

```systemverilog
class axi_scoreboard extends uvm_scoreboard;
  uvm_tlm_analysis_fifo #(axi_seq_item) exp_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) act_fifo;

  virtual task run_phase(uvm_phase phase);
    axi_seq_item exp_tr, act_tr;
    forever begin
      exp_fifo.get(exp_tr);
      act_fifo.get(act_tr);

      if (exp_tr.compare(act_tr)) begin
        `uvm_info("PASS", "Transactions match!", UVM_LOW)
      end else begin
        `uvm_error("FAIL", "Transactions mismatch!")
      end
    end
  endtask
endclass
```