`ifndef AXI_COVERAGE_SOLUTION_SV
`define AXI_COVERAGE_SOLUTION_SV

// AXI Coverage collector using uvm_subscriber
class axi_coverage_solution extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage_solution)

  // We need to store the current transaction for sampling
  axi_seq_item current_trans;

  // --------------------------------------------------------
  // TODO 1: Define Covergroup - SOLUTION
  // --------------------------------------------------------
  covergroup cg_axi_trans;
    // Coverpoint for Transaction Type
    cp_type: coverpoint current_trans.write_enable {
       bins read_trans  = {0};
       bins write_trans = {1};
    }

    // Coverpoint for Burst Length
    cp_len: coverpoint current_trans.len {
       bins single_beat = {0};
       bins multi_beat  = {[1:15]};
    }

    // Cross Coverage
    cr_type_x_len: cross cp_type, cp_len;
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // --------------------------------------------------------
    // TODO 2: Instantiate Covergroup - SOLUTION
    // --------------------------------------------------------
    cg_axi_trans = new();
  endfunction

  // --------------------------------------------------------
  // TODO 3: Implement write() function - SOLUTION
  // --------------------------------------------------------
  function void write(axi_seq_item t);
    current_trans = t;
    cg_axi_trans.sample();
  endfunction

  virtual function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    // Let's print the coverage at the end of the simulation
    if (cg_axi_trans != null) begin
       `uvm_info("COVERAGE", $sformatf("Coverage for cg_axi_trans: %0f%%", cg_axi_trans.get_coverage()), UVM_NONE)
    end
  endfunction

endclass

`endif