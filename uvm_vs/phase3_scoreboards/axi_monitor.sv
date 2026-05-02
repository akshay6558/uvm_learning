class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface to observe signals
  virtual axi_if vif;

  // Analysis port to broadcast observed transactions
  // TODO 1: Declare a uvm_analysis_port parameterized with axi_seq_item named 'ap'

  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Get virtual interface from config_db
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "Virtual interface must be set for: ", get_full_name(), ".vif");
    end

    // TODO 2: Instantiate the analysis port 'ap'
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      item = axi_seq_item::type_id::create("item");

      // Wait for reset to be de-asserted
      wait(vif.reset_n == 1'b1);

      // TODO 3: Implement logic to sample the interface signals at the clock edge
      // Hint: Wait for valid and ready signals to both be high to capture data.
      // Example for write:
      // @(posedge vif.clk);
      // if (vif.awvalid && vif.awready && vif.wvalid && vif.wready) begin
      //   item.write_enable = 1'b1;
      //   item.addr = vif.awaddr;
      //   item.wdata = vif.wdata;
      //   ...
      // end

      // TODO 4: Broadcast the captured item through the analysis port
      // Hint: ap.write(item);
    end
  endtask

endclass
