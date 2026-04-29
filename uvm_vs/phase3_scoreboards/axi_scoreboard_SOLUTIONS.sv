//==============================================================================
// File: axi_scoreboard_SOLUTIONS.sv
// Description: Reference Solution for AXI Scoreboard
//==============================================================================

//------------------------------------------------------------------------------
// Solution 5: Declare the analysis imp macros
//------------------------------------------------------------------------------
`uvm_analysis_imp_decl(_expected)
`uvm_analysis_imp_decl(_actual)

class axi_scoreboard extends uvm_scoreboard;

  //----------------------------------------------------------------------------
  // Solution 6: Declare the analysis imp ports
  //----------------------------------------------------------------------------
  uvm_analysis_imp_expected#(axi_seq_item, axi_scoreboard) exp_port;
  uvm_analysis_imp_actual#(axi_seq_item, axi_scoreboard)   act_port;

  // Memory model to store expected data (associative array)
  bit [31:0] mem_model [bit[31:0]];

  `uvm_component_utils(axi_scoreboard)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //--------------------------------------------------------------------------
    // Solution 7: Instantiate the analysis imp ports
    //--------------------------------------------------------------------------
    exp_port = new("exp_port", this);
    act_port = new("act_port", this);
  endfunction

  //----------------------------------------------------------------------------
  // Solution 8: Implement write methods
  //----------------------------------------------------------------------------

  virtual function void write_expected(axi_seq_item txn);
    if (txn.write_enable) begin
      // Predictor: Store the written data
      mem_model[txn.addr] = txn.data;
      `uvm_info(get_type_name(), $sformatf("Predictor: Saved Data %0h at Addr %0h", txn.data, txn.addr), UVM_HIGH)
    end
  endfunction

  virtual function void write_actual(axi_seq_item act_txn);
    if (!act_txn.write_enable) begin
      // Evaluator: Check the read data
      if (mem_model.exists(act_txn.addr)) begin
        if (mem_model[act_txn.addr] == act_txn.data) begin
          `uvm_info(get_type_name(), $sformatf("PASS! Addr: %0h Exp: %0h Act: %0h", act_txn.addr, mem_model[act_txn.addr], act_txn.data), UVM_MEDIUM)
        end else begin
          `uvm_error(get_type_name(), $sformatf("FAIL! Addr: %0h Exp: %0h Act: %0h", act_txn.addr, mem_model[act_txn.addr], act_txn.data))
        end
      end else begin
        `uvm_warning(get_type_name(), $sformatf("Read from uninitialized address: %0h", act_txn.addr))
      end
    end
  endfunction

endclass
