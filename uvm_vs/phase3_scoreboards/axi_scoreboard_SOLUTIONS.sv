//==============================================================================
// File: axi_scoreboard_SOLUTIONS.sv
// Description: Solution for AXI Scoreboard
//==============================================================================

`uvm_analysis_imp_decl(_expected)
`uvm_analysis_imp_decl(_actual)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 4 SOLUTION: Declare TLM IMP Ports
  uvm_analysis_imp_expected#(axi_seq_item, axi_scoreboard) expected_export;
  uvm_analysis_imp_actual#(axi_seq_item, axi_scoreboard)   actual_export;

  // TODO 5 SOLUTION: Declare data structure (Associative array keyed by 32-bit addr)
  axi_seq_item expected_data[bit[31:0]];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    expected_export = new("expected_export", this);
    actual_export   = new("actual_export", this);
  endfunction

  virtual function void write_expected(axi_seq_item trans);
    `uvm_info("SCB", $sformatf("Storing expected WRITE at addr 0x%0h, Data: 0x%0h", trans.addr, trans.data), UVM_MEDIUM)
    expected_data[trans.addr] = trans;
  endfunction

  virtual function void write_actual(axi_seq_item trans);
    axi_seq_item expected_trans;

    // TODO 6 SOLUTION: Checking logic
    if (expected_data.exists(trans.addr)) begin
      expected_trans = expected_data[trans.addr];

      if (expected_trans.data == trans.data) begin
        `uvm_info("SCB", $sformatf("PASS: Addr 0x%0h Data Matches 0x%0h", trans.addr, trans.data), UVM_LOW)
      end else begin
        `uvm_error("SCB", $sformatf("FAIL: Addr 0x%0h | Expected Data: 0x%0h | Actual Data: 0x%0h",
                                    trans.addr, expected_trans.data, trans.data))
      end

      // Cleanup
      expected_data.delete(trans.addr);

    end else begin
      `uvm_error("SCB", $sformatf("FAIL: Received actual transaction for unknown address 0x%0h", trans.addr))
    end
  endfunction

  virtual function void check_phase(uvm_phase phase);
    if (expected_data.size() > 0) begin
      `uvm_error("SCB", $sformatf("Test ended with %0d unchecked expected transactions!", expected_data.size()))
    end
  endfunction

endclass
