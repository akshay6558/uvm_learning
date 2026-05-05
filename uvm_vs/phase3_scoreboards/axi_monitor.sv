class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface handle for observing DUT signals
  virtual axi_if vif;

  // TODO 1: Declare a uvm_analysis_port parameterized with axi_seq_item named 'ap'
  // Hint: uvm_analysis_port #(...) ap;


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Get the virtual interface from the config DB
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("MON", "Could not get virtual interface")
    end

    // TODO 2: Instantiate the analysis port 'ap' using new()

  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item txn;

    // TODO 3: Implement the monitor sampling loop.
    // 1. Create an infinite loop (forever).
    // 2. Wait for a valid clock edge where BOTH valid and ready are high.
    //    Hint: @(posedge vif.clk iff (vif.valid === 1'b1 && vif.ready === 1'b1));
    // 3. Create a new transaction object 'txn'.
    // 4. Sample vif.addr, vif.wdata, and vif.write_enable into the 'txn' fields.
    // 5. Broadcast the transaction via the analysis port 'ap.write(txn)'.



  endtask
endclass
