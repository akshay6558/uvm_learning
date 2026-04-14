`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

// Note: To use uvm_tlm_analysis_fifo, we need to import uvm_pkg
import uvm_pkg::*;
`include "uvm_macros.svh"

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare two uvm_analysis_export parameterised with axi_seq_item
  // One for expected transactions (from reference model), one for actual (from DUT monitor)
  // Example: uvm_analysis_export#(axi_seq_item) exp_port;

  // TODO 2: Declare two uvm_tlm_analysis_fifo parameterised with axi_seq_item
  // FIFOs will buffer the transactions until the scoreboard is ready to compare them
  // Example: uvm_tlm_analysis_fifo#(axi_seq_item) exp_fifo;

  // Internal memory representation (simple associative array for memory modeling)
  logic [31:0] memory [logic [31:0]];

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Instantiate the exports and FIFOs
    // Example: exp_port = new("exp_port", this);
    // Example: exp_fifo = new("exp_fifo", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // TODO 4: Connect the exports to the analysis exports of the FIFOs
    // Example: exp_port.connect(exp_fifo.analysis_export);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item exp_item, act_item;

    forever begin
      // TODO 5: Get items from the FIFOs
      // Hint: Use exp_fifo.get(exp_item) and act_fifo.get(act_item)
      // Note: get() is a blocking call, it waits until an item is available

      // Example implementation:
      /*
      exp_fifo.get(exp_item);
      act_fifo.get(act_item);

      // Perform comparison
      if (exp_item.write_enable) begin
         // Memory write: Update internal memory model
         memory[exp_item.addr] = exp_item.wdata;
         `uvm_info(get_type_name(), $sformatf("Scoreboard Write: Addr=%0h, Data=%0h", exp_item.addr, exp_item.wdata), UVM_LOW)
      end else begin
         // Memory read: Compare actual data with expected data (from memory model)
         if (memory.exists(exp_item.addr)) begin
             if (act_item.rdata !== memory[exp_item.addr]) begin
                 `uvm_error(get_type_name(), $sformatf("Data Mismatch! Addr: %0h, Expected: %0h, Actual: %0h", exp_item.addr, memory[exp_item.addr], act_item.rdata))
             end else begin
                 `uvm_info(get_type_name(), $sformatf("Data Match! Addr: %0h, Data: %0h", exp_item.addr, act_item.rdata), UVM_LOW)
             end
         end else begin
             `uvm_warning(get_type_name(), $sformatf("Read from uninitialized memory address: %0h", exp_item.addr))
         end
      end
      */
    end
  endtask

endclass

`endif
