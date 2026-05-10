`ifndef AXI_SCOREBOARD_SOLUTIONS_SV
`define AXI_SCOREBOARD_SOLUTIONS_SV

// SOLUTION 1: Declare two custom TLM analysis implementations using `uvm_analysis_imp_decl
`uvm_analysis_imp_decl(_expected)
`uvm_analysis_imp_decl(_actual)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // SOLUTION 2: Declare the two analysis exports using the types created in SOLUTION 1.
  uvm_analysis_imp_expected #(axi_seq_item, axi_scoreboard) exp_export;
  uvm_analysis_imp_actual   #(axi_seq_item, axi_scoreboard) act_export;

  // Storage for expected transactions
  axi_seq_item exp_queue[$];

  // Statistics
  int num_matches = 0;
  int num_mismatches = 0;

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // SOLUTION 3: Construct the two exports using new().
    exp_export = new("exp_export", this);
    act_export = new("act_export", this);
  endfunction

  // SOLUTION 4: Implement the write_expected() method.
  virtual function void write_expected(axi_seq_item t);
    exp_queue.push_back(t);
    `uvm_info("SCB", $sformatf("Stored Expected: Addr=%0h, Data=%0h", t.addr, t.data), UVM_HIGH)
  endfunction

  // SOLUTION 5: Implement the write_actual() method.
  virtual function void write_actual(axi_seq_item t);
    axi_seq_item exp;

    if(exp_queue.size() == 0) begin
      `uvm_error("SCB", "Received actual transaction but expected queue is empty!")
      return;
    end

    exp = exp_queue.pop_front();

    // Note: Assuming axi_seq_item implements do_compare() correctly.
    // If not, manual field comparison is needed: if(exp.addr == t.addr && ...)
    if(exp.compare(t)) begin
      num_matches++;
      `uvm_info("SCB", "TRANSACTION MATCH!", UVM_MEDIUM)
    end else begin
      num_mismatches++;
      `uvm_error("SCB", $sformatf("MISMATCH! Exp(Addr=%0h, Data=%0h) vs Act(Addr=%0h, Data=%0h)",
                                  exp.addr, exp.data, t.addr, t.data))
    end
  endfunction

  function void report_phase(uvm_phase phase);
    `uvm_info("SCB_REPORT", $sformatf("Matches: %0d, Mismatches: %0d", num_matches, num_mismatches), UVM_NONE)
  endfunction

endclass

`endif
