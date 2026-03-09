`ifndef AXI_COVERAGE_SV
`define AXI_COVERAGE_SV

// AXI Coverage Collector
// Receives transactions from the Monitor and samples Functional Coverage
class axi_coverage extends uvm_subscriber#(axi_seq_item);
    `uvm_component_utils(axi_coverage)

    // Current transaction to sample
    axi_seq_item cov_trans;

    // TODO 1: Define a SystemVerilog covergroup called cg_axi_bus
    // Include the following coverpoints:
    // 1. cp_addr: A 32-bit address. Define bins for low_mem (0x0-0xFF), mid_mem (0x100-0xFFFF), and high_mem (0x10000-0xFFFFFFFF).
    // 2. cp_op: A 1-bit write_enable. Define bins for READ (0) and WRITE (1).
    // 3. cx_addr_op: A cross coverage between cp_addr and cp_op.



    function new(string name="axi_coverage", uvm_component parent=null);
        super.new(name, parent);
        // TODO 2: Instantiate the covergroup

    endfunction

    // Implement the write() method required by uvm_subscriber
    virtual function void write(axi_seq_item t);
        // Assign the incoming transaction to the local member
        cov_trans = t;

        // TODO 3: Sample the covergroup


        `uvm_info(get_type_name(), $sformatf("Sampled Coverage. Current Coverage: %0.2f%%", cg_axi_bus.get_inst_coverage()), UVM_HIGH)
    endfunction

    // TODO 4: In the extract_phase, report the final coverage percentage
    // Use `uvm_info



endclass

`endif