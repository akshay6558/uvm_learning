`ifndef AXI_SCOREBOARD_SOLUTIONS_SV
`define AXI_SCOREBOARD_SOLUTIONS_SV

import uvm_pkg::*;
`include "uvm_macros.svh"

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // Exports to receive expected and actual transactions
  uvm_analysis_export#(axi_seq_item) exp_port;
  uvm_analysis_export#(axi_seq_item) act_port;

  // FIFOs to buffer transactions
  uvm_tlm_analysis_fifo#(axi_seq_item) exp_fifo;
  uvm_tlm_analysis_fifo#(axi_seq_item) act_fifo;

  // Internal memory representation (simple associative array for memory modeling)
  logic [31:0] memory [logic [31:0]];

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Instantiate exports and FIFOs
    exp_port = new("exp_port", this);
    act_port = new("act_port", this);

    exp_fifo = new("exp_fifo", this);
    act_fifo = new("act_fifo", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // Connect exports to FIFO analysis exports
    exp_port.connect(exp_fifo.analysis_export);
    act_port.connect(act_fifo.analysis_export);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item exp_item, act_item;

    forever begin
      // Wait for items from both FIFOs
      exp_fifo.get(exp_item);
      act_fifo.get(act_item);

      // Verify that the transactions correspond to the same operation
      if (exp_item.addr !== act_item.addr || exp_item.write_enable !== act_item.write_enable) begin
          `uvm_error(get_type_name(), $sformatf("Transaction Mismatch! Exp Addr: %0h, Act Addr: %0h, Exp WE: %0b, Act WE: %0b",
                     exp_item.addr, act_item.addr, exp_item.write_enable, act_item.write_enable))
          continue; // Skip comparison if transactions don't align
      end

      // Perform comparison logic
      if (exp_item.write_enable) begin
         // Memory write: Update internal memory model using actual data
         // (Assuming write data was correctly sampled by monitor)
         memory[act_item.addr] = act_item.wdata;
         `uvm_info(get_type_name(), $sformatf("Scoreboard Write: Addr=%0h, Data=%0h", act_item.addr, act_item.wdata), UVM_LOW)
      end else begin
         // Memory read: Compare actual data with expected data (from memory model)
         if (memory.exists(act_item.addr)) begin
             if (act_item.rdata !== memory[act_item.addr]) begin
                 `uvm_error(get_type_name(), $sformatf("Data Mismatch! Addr: %0h, Expected: %0h, Actual: %0h", act_item.addr, memory[act_item.addr], act_item.rdata))
             end else begin
                 `uvm_info(get_type_name(), $sformatf("Data Match! Addr: %0h, Data: %0h", act_item.addr, act_item.rdata), UVM_LOW)
             end
         end else begin
             `uvm_warning(get_type_name(), $sformatf("Read from uninitialized memory address: %0h", act_item.addr))
         end
      end
    end
  endtask

endclass

`endif
