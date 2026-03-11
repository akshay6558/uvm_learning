`ifndef AXI_COVERAGE_SV
`define AXI_COVERAGE_SV

// AXI Coverage collector using uvm_subscriber
class axi_coverage extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage)

  // We need to store the current transaction for sampling
  axi_seq_item current_trans;

  // --------------------------------------------------------
  // TODO 1: Define Covergroup
  // --------------------------------------------------------
  // Define a covergroup named `cg_axi_trans`
  // Inside the covergroup, define coverpoints for:
  // 1. Transaction Type (Read vs Write) using `current_trans.write_enable`
  // 2. Burst Length using `current_trans.len` (Create bins for single-beat and multi-beat bursts)
  // 3. Cross coverage of Transaction Type x Burst Length
  // ...

  // Example structure:
  // covergroup cg_axi_trans;
  //   cp_type: coverpoint current_trans.write_enable {
  //      bins write_trans = {1};
  //      bins read_trans = {0};
  //   }
  //   ...
  // endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // --------------------------------------------------------
    // TODO 2: Instantiate Covergroup
    // --------------------------------------------------------
    // Instantiate the covergroup here
    // cg_axi_trans = new();
  endfunction

  // --------------------------------------------------------
  // TODO 3: Implement write() function
  // --------------------------------------------------------
  // This is the implementation of the pure virtual function from uvm_subscriber
  // 1. Assign `t` to `current_trans`
  // 2. Call the sample() method on your covergroup
  //
  // function void write(axi_seq_item t);
  //   // ...
  // endfunction

  virtual function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    // Let's print the coverage at the end of the simulation
    // Note: this assumes the covergroup was successfully created
    // if (cg_axi_trans != null) begin
    //   `uvm_info("COVERAGE", $sformatf("Coverage for cg_axi_trans: %0f%%", cg_axi_trans.get_coverage()), UVM_NONE)
    // end
  endfunction

endclass

`endif
