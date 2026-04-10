`ifndef AXI_MONITOR_SOLUTIONS_SV
`define AXI_MONITOR_SOLUTIONS_SV

class axi_monitor_SOLUTIONS extends uvm_monitor;
  `uvm_component_utils(axi_monitor_SOLUTIONS)

  virtual axi_if vif;

  // SOLUTION 1: Declare the TLM analysis port
  uvm_analysis_port #(axi_seq_item) ap;

  int agent_id;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".vif"});
    end

    // SOLUTION 2: Instantiate the analysis port
    ap = new("ap", this);

  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item req;

    forever begin
      @(posedge vif.clk iff vif.rst_n);

      req = axi_seq_item::type_id::create("req");

      // SOLUTION 3: Simplified observation logic for an AXI transaction
      // Note: A full AXI monitor requires complex state machines to handle out-of-order
      // and overlapping channels independently. This is a simplified, linear example.

      // Wait for a valid address phase (either Read or Write)
      do begin
        @(posedge vif.clk);
      end while (!((vif.awvalid && vif.awready) || (vif.arvalid && vif.arready)));

      if (vif.awvalid && vif.awready) begin
        // Write transaction detected
        req.write_enable = 1;
        req.addr = vif.awaddr;

        // Wait for data phase
        do begin
            @(posedge vif.clk);
        end while (!(vif.wvalid && vif.wready));
        req.wdata = vif.wdata;

        // Wait for response phase
        do begin
            @(posedge vif.clk);
        end while (!(vif.bvalid && vif.bready));
        req.bresp = vif.bresp;

      end else if (vif.arvalid && vif.arready) begin
        // Read transaction detected
        req.write_enable = 0;
        req.addr = vif.araddr;

        // Wait for data/response phase
        do begin
            @(posedge vif.clk);
        end while (!(vif.rvalid && vif.rready));
        req.rdata = vif.rdata;
        req.rresp = vif.rresp;
      end

      // SOLUTION 4: Broadcast the fully assembled transaction
      ap.write(req);
      `uvm_info(get_type_name(), $sformatf("Monitored TX: \n%s", req.sprint()), UVM_HIGH)

    end
  endtask

endclass : axi_monitor_SOLUTIONS

`endif
