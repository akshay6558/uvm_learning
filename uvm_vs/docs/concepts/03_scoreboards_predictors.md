# Concept 3: Scoreboards and Predictors

## What is a Scoreboard?
A Scoreboard is a `uvm_component` that acts as the ultimate judge of correctness in your verification environment. It compares the expected behavior (predicted behavior) against the actual behavior observed from the DUT.

## Key Responsibilities
1.  **Receive inputs:** Collect transactions driven into the DUT.
2.  **Predict outputs:** Calculate what the DUT *should* do (Predictor).
3.  **Receive outputs:** Collect actual transactions coming out of the DUT.
4.  **Compare:** Match predicted outputs with actual outputs (Evaluator).

## TLM Analysis Exports
While a Monitor uses an `uvm_analysis_port` to broadcast, a Scoreboard uses `uvm_analysis_imp` (Implementation) to receive.

For a Scoreboard checking an AXI interface, it usually needs two connections:
1.  `item_collected_export`: Receiving inputs from the Master agent.
2.  `item_observed_export`: Receiving outputs from the Slave/Output agent.

Because a component can't have two identical `write()` functions, we use TLM FIFOs or specialized macro macros (`` `uvm_analysis_imp_decl `) to handle multiple inputs.

## Using uvm_tlm_analysis_fifo
A cleaner way to handle incoming data is to use `uvm_tlm_analysis_fifo`.
1. The monitor writes into the FIFO.
2. The scoreboard's `run_phase` reads from the FIFO using a blocking `get()`.
This decouples the timing between the monitor and scoreboard.

## The Predictor Model
The predictor is often a reference model written in SystemVerilog, C/C++, or Python. In our basic AXI environment, a memory array (`logic [31:0] mem [int]`) often serves as our reference model.

## Example Flow
```systemverilog
class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // Receiving FIFOs
  uvm_tlm_analysis_fifo #(axi_seq_item) master_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) slave_fifo;

  // Reference Model
  logic [31:0] ref_mem [int];

  function void build_phase(uvm_phase phase);
    master_fifo = new("master_fifo", this);
    slave_fifo = new("slave_fifo", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item m_item, s_item;
    forever begin
      // Get item from Master (Predict)
      master_fifo.get(m_item);
      if (m_item.write_enable) begin
        ref_mem[m_item.addr] = m_item.data; // Update Predictor
      end

      // Get item from Slave (Evaluate)
      slave_fifo.get(s_item);
      if (!s_item.write_enable) begin
        // Compare Actual vs Expected
        if (s_item.data !== ref_mem[s_item.addr])
          `uvm_error("SCB", "Mismatch!")
      end
    end
  endtask
endclass
```
