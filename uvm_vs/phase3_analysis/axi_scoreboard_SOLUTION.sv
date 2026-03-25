`ifndef AXI_SCOREBOARD_SOLUTION_SV
`define AXI_SCOREBOARD_SOLUTION_SV

// Define specialized analysis import macros for multiple inputs
`uvm_analysis_imp_decl(_actual)
`uvm_analysis_imp_decl(_expected)

class axi_scoreboard_solution extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard_solution)

  // SOLUTION 5: Declare two analysis imp ports: actual_imp and expected_imp
  uvm_analysis_imp_actual   #(axi_seq_item, axi_scoreboard_solution) actual_imp;
  uvm_analysis_imp_expected #(axi_seq_item, axi_scoreboard_solution) expected_imp;

  // Associative array to act as a sparse memory map predictor
  logic [31:0] mem_model [logic [31:0]];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // SOLUTION 6: Instantiate the imp ports
    actual_imp   = new("actual_imp", this);
    expected_imp = new("expected_imp", this);
  endfunction

  // SOLUTION 7: Implement write_expected (from a reference model, if any)
  // For this exercise, we'll act as our own reference model using the associative array.
  virtual function void write_expected(axi_seq_item t);
    // This could receive transactions from a predictor
    `uvm_info("SCB_EXP", $sformatf("Expected Transaction Recv: Addr=%0h", t.addr), UVM_HIGH)
  endfunction

  // SOLUTION 8: Implement write_actual (from the DUT monitor)
  virtual function void write_actual(axi_seq_item t);
    // Process write transactions by updating mem_model
    if (t.write_enable) begin
      mem_model[t.addr] = t.wdata;
      `uvm_info("SCB_MEM", $sformatf("Memory Updated: Addr=%0h Data=%0h", t.addr, t.wdata), UVM_HIGH)
    end
    // Process read transactions by comparing t.rdata against mem_model[t.addr]
    else begin
      if (mem_model.exists(t.addr)) begin
        if (mem_model[t.addr] == t.rdata) begin
           `uvm_info("SCB_PASS", $sformatf("Read MATCH! Addr=%0h Data=%0h", t.addr, t.rdata), UVM_LOW)
        end else begin
           `uvm_error("SCB_FAIL", $sformatf("Read MISMATCH! Addr=%0h Exp=%0h Act=%0h", t.addr, mem_model[t.addr], t.rdata))
        end
      end else begin
         `uvm_warning("SCB_UNINIT", $sformatf("Read from uninitialized address: %0h", t.addr))
      end
    end
  endfunction

endclass

`endif