`ifndef AXI_AGENT_SOLUTIONS_SV
`define AXI_AGENT_SOLUTIONS_SV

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
    axi_agent_config cfg;

    // TODO 2: Declare an analysis port to broadcast the monitor's data outside the Agent
    uvm_analysis_port#(axi_seq_item) ap;

    function new(string name="axi_agent", uvm_component parent=null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        // TODO 3: Retrieve the configuration object from the config_db
        if (!uvm_config_db#(axi_agent_config)::get(this, "", "config", cfg)) begin
            `uvm_fatal(get_type_name(), "Failed to get Agent Configuration from config DB!")
        end

        // TODO 4: Instantiate the analysis port
        ap = new("ap", this);

        // TODO 5: Always build the monitor (it's needed for both active and passive modes)
        monitor = axi_monitor::type_id::create("monitor", this);

        // TODO 6: Conditionally build the sequencer and driver IF cfg.is_active == UVM_ACTIVE
        if (cfg.is_active == UVM_ACTIVE) begin
            sequencer = axi_sequencer::type_id::create("sequencer", this);
            driver    = axi_driver::type_id::create("driver", this);
        end

        // TODO 7: Conditionally build the coverage collector IF cfg.has_coverage == 1
        if (cfg.has_coverage == 1) begin
            coverage = axi_coverage::type_id::create("coverage", this);
        end
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        // TODO 8: Connect the monitor's analysis port to the Agent's analysis port
        monitor.ap.connect(this.ap);

        // TODO 9: Conditionally connect the Driver's seq_item_port to the Sequencer's seq_item_export
        // IF cfg.is_active == UVM_ACTIVE
        if (cfg.is_active == UVM_ACTIVE) begin
            driver.seq_item_port.connect(sequencer.seq_item_export);
        end

        // TODO 10: Conditionally connect the monitor's analysis port to the Coverage collector's analysis export
        // IF cfg.has_coverage == 1
        if (cfg.has_coverage == 1) begin
            monitor.ap.connect(coverage.analysis_export);
        end
    endfunction

endclass

`endif