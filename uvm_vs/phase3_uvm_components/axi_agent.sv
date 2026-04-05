class axi_agent extends uvm_agent;
  `uvm_component_utils(axi_agent)

  axi_driver    driver;
  axi_sequencer sequencer;
  axi_monitor   monitor;

  // TODO 1: Declare an analysis port to expose the monitor's ap to the environment
  // uvm_analysis_port#(axi_seq_item) ap;

  // TODO 2: Declare a configuration object handle
  // axi_env_config cfg;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 3: Get the configuration object from uvm_config_db
    // Check if it exists. If not, raise a uvm_fatal.


    // TODO 4: Construct the monitor (always constructed, regardless of active/passive)
    // monitor = axi_monitor::type_id::create("monitor", this);

    // TODO 5: Construct the driver and sequencer ONLY IF the agent is configured as UVM_ACTIVE
    // Hint: Check cfg.is_active or get_is_active()


  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 6: Connect the agent's analysis port to the monitor's analysis port

    // TODO 7: If the agent is UVM_ACTIVE, connect the driver's seq_item_port to the sequencer's seq_item_export

  endfunction

endclass
