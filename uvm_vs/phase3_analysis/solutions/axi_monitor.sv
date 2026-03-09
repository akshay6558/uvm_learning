class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface handle
  virtual axi_if vif;

  // Analysis port to broadcast transactions
  uvm_analysis_port#(axi_seq_item) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // TODO 1: Create the analysis port 'ap' using 'new'
    ap = new("ap", this);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Get virtual interface from config db
    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".vif"});
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item trans;

    forever begin
      // Wait for a valid transaction on the bus
      @(posedge vif.clk);

      // TODO 2: Check for valid and ready signals (e.g., AXI Write Address Phase)
      if (vif.awvalid && vif.awready) begin

        // Create a new transaction object
        trans = axi_seq_item::type_id::create("trans");

        // TODO 3: Sample the signals from the virtual interface into 'trans'
        trans.addr = vif.awaddr;
        trans.write_enable = 1; // It's an AW phase
        // Add more sampling for wdata, awlen, awsize, etc. as appropriate

        // TODO 4: Broadcast the transaction to any connected components
        ap.write(trans);

        `uvm_info("MONITOR", $sformatf("Collected Write Transaction to Addr: %0h", trans.addr), UVM_MEDIUM)
      end
    end
  endtask
endclass
