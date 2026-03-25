`ifndef AXI_MONITOR_SV
`define AXI_MONITOR_SV

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  virtual axi_if vif;

  // TODO 1: Declare an analysis port named 'ap'
  // Hint: uvm_analysis_port #(T) port_name;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".vif"});
    end

    // TODO 2: Instantiate the analysis port 'ap'
    // Hint: ap = new("ap", this);

  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item txn;

    forever begin
      @(posedge vif.clk);

      // Look for a completed transaction (simplistic AXI check for learning)
      // A full AXI monitor would track independent channels (AW, W, B, AR, R)

      if (vif.awvalid && vif.awready && vif.wvalid && vif.wready) begin
        // TODO 3: Create a new transaction object
        // Hint: txn = axi_seq_item::type_id::create("txn");

        // TODO 4: Populate the transaction with observed data from vif
        // txn.addr = vif.awaddr;
        // txn.wdata = vif.wdata;
        // txn.write_enable = 1;

        // Broadcast the transaction to the scoreboard/coverage
        ap.write(txn);
        `uvm_info("MON", $sformatf("Monitored WRITE: Addr=%0h Data=%0h", txn.addr, txn.wdata), UVM_HIGH)
      end
      else if (vif.arvalid && vif.arready && vif.rvalid && vif.rready) begin
        txn = axi_seq_item::type_id::create("txn");
        txn.addr = vif.araddr;
        txn.rdata = vif.rdata;
        txn.write_enable = 0;

        ap.write(txn);
        `uvm_info("MON", $sformatf("Monitored READ: Addr=%0h Data=%0h", txn.addr, txn.rdata), UVM_HIGH)
      end
    end
  endtask
endclass

`endif