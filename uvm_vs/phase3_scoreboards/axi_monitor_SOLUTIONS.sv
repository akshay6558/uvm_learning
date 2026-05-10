`ifndef AXI_MONITOR_SOLUTIONS_SV
`define AXI_MONITOR_SOLUTIONS_SV

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  virtual axi_if vif;

  // SOLUTION 1: Declare an analysis port for broadcasting axi_seq_item transactions.
  uvm_analysis_port #(axi_seq_item) ap;

  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("MON", "Virtual interface not found!")
    end

    // SOLUTION 2: Create the analysis port 'ap' using the new() constructor.
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item txn;

    forever begin
      txn = axi_seq_item::type_id::create("txn");

      // Wait for valid handshake on the bus
      @(posedge vif.clk iff (vif.awvalid && vif.awready));

      `uvm_info("MON", "Observed AXI Write transaction on bus", UVM_HIGH)

      // Sample the bus signals into the transaction object
      txn.addr = vif.awaddr;
      txn.data = vif.wdata;
      txn.id   = vif.awid;

      // Wait for response
      @(posedge vif.clk iff (vif.bvalid && vif.bready));
      txn.resp = vif.bresp;

      // SOLUTION 3: Broadcast the sampled transaction 'txn' via the analysis port.
      ap.write(txn);
    end
  endtask

endclass

`endif
