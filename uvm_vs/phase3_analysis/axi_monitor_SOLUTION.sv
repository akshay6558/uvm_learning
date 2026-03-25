`ifndef AXI_MONITOR_SOLUTION_SV
`define AXI_MONITOR_SOLUTION_SV

class axi_monitor_solution extends uvm_monitor;
  `uvm_component_utils(axi_monitor_solution)

  virtual axi_if vif;

  // SOLUTION 1: Declare an analysis port named 'ap'
  uvm_analysis_port #(axi_seq_item) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".vif"});
    end

    // SOLUTION 2: Instantiate the analysis port 'ap'
    ap = new("ap", this);

  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item txn;

    forever begin
      @(posedge vif.clk);

      // Look for a completed transaction (simplistic AXI check for learning)
      // A full AXI monitor would track independent channels (AW, W, B, AR, R)

      if (vif.awvalid && vif.awready && vif.wvalid && vif.wready) begin
        // SOLUTION 3: Create a new transaction object
        txn = axi_seq_item::type_id::create("txn");

        // SOLUTION 4: Populate the transaction with observed data from vif
        txn.addr = vif.awaddr;
        txn.wdata = vif.wdata;
        txn.write_enable = 1;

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