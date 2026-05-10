`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

// TODO 1: Declare two custom TLM analysis implementations using `uvm_analysis_imp_decl
// One for _expected and one for _actual.

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 2: Declare the two analysis exports using the types created in TODO 1.
  // Name them 'exp_export' and 'act_export'.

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
    // TODO 3: Construct the two exports using new().
  endfunction

  // TODO 4: Implement the write_expected() method.
  // It should take an axi_seq_item and push it to the back of exp_queue.

  // TODO 5: Implement the write_actual() method.
  // It should:
  // 1. Check if exp_queue size > 0. If not, throw a UVM_ERROR.
  // 2. Pop the front item from exp_queue.
  // 3. Compare the popped item with the received item.
  // 4. Update num_matches or num_mismatches based on comparison result.

  function void report_phase(uvm_phase phase);
    `uvm_info("SCB_REPORT", $sformatf("Matches: %0d, Mismatches: %0d", num_matches, num_mismatches), UVM_NONE)
  endfunction

endclass

`endif
