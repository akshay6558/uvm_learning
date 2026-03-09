`ifndef AXI_COVERAGE_SOLUTIONS_SV
`define AXI_COVERAGE_SOLUTIONS_SV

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
    covergroup cg_axi_bus;
        option.per_instance = 1;

        cp_addr : coverpoint cov_trans.addr {
            bins low_mem  = {[32'h0 : 32'hFF]};
            bins mid_mem  = {[32'h100 : 32'hFFFF]};
            bins high_mem = {[32'h10000 : 32'hFFFFFFFF]};
        }

        cp_op : coverpoint cov_trans.write_enable {
            bins read  = {0};
            bins write = {1};
        }

        cx_addr_op : cross cp_addr, cp_op;
    endgroup

    function new(string name="axi_coverage", uvm_component parent=null);
        super.new(name, parent);
        // TODO 2: Instantiate the covergroup
        cg_axi_bus = new();
    endfunction

    // Implement the write() method required by uvm_subscriber
    virtual function void write(axi_seq_item t);
        // Assign the incoming transaction to the local member
        cov_trans = t;

        // TODO 3: Sample the covergroup
        if (cov_trans != null) begin
            cg_axi_bus.sample();
        end

        `uvm_info(get_type_name(), $sformatf("Sampled Coverage. Current Coverage: %0.2f%%", cg_axi_bus.get_inst_coverage()), UVM_HIGH)
    endfunction

    // TODO 4: In the extract_phase, report the final coverage percentage
    // Use `uvm_info
    virtual function void extract_phase(uvm_phase phase);
        super.extract_phase(phase);
        `uvm_info(get_type_name(), $sformatf("Final Coverage: %0.2f%%", cg_axi_bus.get_inst_coverage()), UVM_LOW)
    endfunction

endclass

`endif