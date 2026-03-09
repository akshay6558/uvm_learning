`ifndef AXI_AGENT_CONFIG_SOLUTIONS_SV
`define AXI_AGENT_CONFIG_SOLUTIONS_SV

// AXI Agent Configuration Object
// Contains flags and virtual interfaces to configure the Agent dynamically
class axi_agent_config extends uvm_object;
    `uvm_object_utils(axi_agent_config)

    // TODO 1: Declare an active/passive flag
    // Use the built-in uvm_active_passive_enum type. Default it to UVM_ACTIVE.
    uvm_active_passive_enum is_active = UVM_ACTIVE;

    // TODO 2: Declare a boolean flag for coverage collection
    // bit has_coverage = 1;
    bit has_coverage = 1;

    // TODO 3: Declare a virtual interface handle
    // virtual axi_if vif;
    virtual axi_if vif;

    // TODO 4: Add any protocol-specific configuration
    // e.g., error injection probability, burst length limits, etc.
    // int error_injection_prob = 0;
    int error_injection_prob = 0;
    int max_burst_length = 256;

    function new(string name="axi_agent_config");
        super.new(name);
    endfunction

endclass

`endif