class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface handle for observing DUT signals
  virtual axi_if vif;

  // Analysis port parameterized with axi_seq_item named 'ap'
  uvm_analysis_port #(axi_seq_item) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Get the virtual interface from the config DB
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("MON", "Could not get virtual interface")
    end

    // Instantiate the analysis port
    ap = new("ap", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item txn;

    forever begin
      // Wait for a valid handshake
      @(posedge vif.clk iff (vif.valid === 1'b1 && vif.ready === 1'b1));

      // Create a new transaction object
      txn = axi_seq_item::type_id::create("txn");

      // Sample signals
      txn.addr         = vif.addr;
      txn.wdata        = vif.wdata;
      txn.write_enable = vif.write_enable;

      // Broadcast the transaction
      ap.write(txn);
    end
  endtask
endclass
