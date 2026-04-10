`ifndef AXI_MONITOR_SV
`define AXI_MONITOR_SV

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface handle
  virtual axi_if vif;

  // TODO 1: Declare a TLM analysis port to broadcast monitored transactions
  // - Name it 'ap'
  // - It should broadcast objects of type 'axi_seq_item'
  // uvm_analysis_port #(...) ap;

  // Configuration object (optional but good practice)
  int agent_id;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".vif"});
    end

    // TODO 2: Instantiate the analysis port
    // ap = new("ap", this);

  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item req;

    forever begin
      // Wait for reset to deassert
      @(posedge vif.clk iff vif.rst_n);

      // Create a new transaction object
      req = axi_seq_item::type_id::create("req");

      // TODO 3: Implement passive observation logic
      // - Wait until there is a valid handshake on the bus (e.g., AWVALID & AWREADY for write addr)
      // - Capture the signals from the virtual interface into the 'req' object properties
      //   (e.g., req.addr = vif.awaddr; req.write_enable = 1; etc.)
      // - Be careful about timing (observe at posedge clk, typically slightly before or right on the edge depending on setup)

      // Example placeholder logic:
      // @(posedge vif.clk);
      // if (vif.awvalid && vif.awready) begin
      //    req.addr = vif.awaddr;
      //    req.write_enable = 1;
      //    // ... observe data and response ...
      // end

      // TODO 4: Broadcast the captured transaction through the analysis port
      // if (transaction_fully_captured) begin
      //    ap.write(req);
      //    `uvm_info(get_type_name(), $sformatf("Monitored TX: %s", req.convert2string()), UVM_HIGH)
      // end

    end
  endtask

endclass : axi_monitor

`endif
