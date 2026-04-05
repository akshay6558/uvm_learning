class axi_agent extends uvm_agent;
  `uvm_component_utils(axi_agent)

  axi_driver    driver;
  axi_sequencer sequencer;
  axi_monitor   monitor;

  // SOLUTION 1: Declare an analysis port
  uvm_analysis_port#(axi_seq_item) ap;

  // SOLUTION 2: Declare a configuration object handle
  axi_env_config cfg;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // SOLUTION 3: Get the configuration object from uvm_config_db
    if(!uvm_config_db#(axi_env_config)::get(this, "", "cfg", cfg)) begin
      `uvm_fatal("NOCFG", "Configuration object not found in uvm_config_db")
    end

    // SOLUTION 4: Construct the monitor
    monitor = axi_monitor::type_id::create("monitor", this);

    // SOLUTION 5: Construct driver and sequencer if ACTIVE
    if(cfg.is_active == UVM_ACTIVE) begin
      driver    = axi_driver::type_id::create("driver", this);
      sequencer = axi_sequencer::type_id::create("sequencer", this);
    end
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // SOLUTION 6: Connect analysis ports
    ap = monitor.ap;

    // SOLUTION 7: Connect driver to sequencer if ACTIVE
    if(cfg.is_active == UVM_ACTIVE) begin
      driver.seq_item_port.connect(sequencer.seq_item_export);
    end
  endfunction

endclass
