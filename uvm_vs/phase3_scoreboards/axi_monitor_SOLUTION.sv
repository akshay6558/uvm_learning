//==============================================================================
// File: axi_monitor_SOLUTION.sv
// Description: AXI Passive Monitor (SOLUTION)
//==============================================================================

class axi_monitor extends uvm_monitor;

  // TODO 1: Declare the analysis port parameterized with axi_seq_item
  // Hint: uvm_analysis_port #(...) port_name;

  // SOLUTION
  uvm_analysis_port #(axi_seq_item) item_collected_port;

  // Virtual interface handle
  virtual axi_if vif;

  `uvm_component_utils(axi_monitor)

  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Get virtual interface from config db
    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "Virtual interface not set in config_db")
    end

    // TODO 2: Instantiate the analysis port
    // Hint: port_name = new("port_name", this);

    // SOLUTION
    item_collected_port = new("item_collected_port", this);

  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      // Wait for a valid transaction handshake (valid AND ready)
      @(posedge vif.clk);

      // TODO 3: Check if a transaction occurred this cycle
      // Hint: A transaction occurs when vif.valid == 1 AND vif.ready == 1

      // SOLUTION
      if (vif.valid == 1'b1 && vif.ready == 1'b1) begin

        // 1. Create a new transaction object
        item = axi_seq_item::type_id::create("item");

        // 2. Sample data from interface into the transaction
        item.addr         = vif.addr;
        item.write_enable = vif.write_enable;
        item.burst_length = vif.burst_length;

        if (vif.write_enable) begin
           item.data = vif.wdata;
           item.bresp = vif.bresp;
        end else begin
           item.rdata = vif.rdata;
           item.rresp = vif.rresp;
        end

        `uvm_info(get_type_name(), $sformatf("Collected item: %s", item.convert2string()), UVM_HIGH)

        // TODO 4: Broadcast the collected item through the analysis port
        // Hint: port_name.write(item);

        // SOLUTION
        item_collected_port.write(item);

      end
    end
  endtask

endclass
