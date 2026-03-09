`ifndef AXI_AGENT_SV
`define AXI_AGENT_SV

// AXI Agent
// Encapsulates Sequencer, Driver, Monitor, and Coverage. Conditionally built based on Config.
class axi_agent extends uvm_agent;
    `uvm_component_utils(axi_agent)

    // Sub-components
    axi_driver      driver;
    axi_sequencer   sequencer;
    axi_monitor     monitor;
    axi_coverage    coverage;

    // TODO 1: Declare a handle to the Agent Configuration object
    // axi_agent_config cfg;


    // TODO 2: Declare an analysis port to broadcast the monitor's data outside the Agent
    // uvm_analysis_port#(axi_seq_item) ap;


    function new(string name="axi_agent", uvm_component parent=null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        // TODO 3: Retrieve the configuration object from the config_db
        // If it doesn't exist, throw a `uvm_fatal.


        // TODO 4: Instantiate the analysis port


        // TODO 5: Always build the monitor (it's needed for both active and passive modes)


        // TODO 6: Conditionally build the sequencer and driver IF cfg.is_active == UVM_ACTIVE


        // TODO 7: Conditionally build the coverage collector IF cfg.has_coverage == 1


    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        // TODO 8: Connect the monitor's analysis port to the Agent's analysis port


        // TODO 9: Conditionally connect the Driver's seq_item_port to the Sequencer's seq_item_export
        // IF cfg.is_active == UVM_ACTIVE


        // TODO 10: Conditionally connect the monitor's analysis port to the Coverage collector's analysis export
        // IF cfg.has_coverage == 1


    endfunction

endclass

`endif