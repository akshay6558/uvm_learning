class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // TODO 1: Declare a uvm_analysis_port parameterized with axi_seq_item
  // Name it 'item_collected_port'
  uvm_analysis_port #(axi_seq_item) item_collected_port;

  virtual axi_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2: Instantiate the analysis port
    item_collected_port = new("item_collected_port", this);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("MON", "Could not get vif")
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item trans;

    forever begin
      trans = axi_seq_item::type_id::create("trans");

      // Wait for valid handshake on the bus
      // TODO 3: Add the wait condition for (vif.valid && vif.ready)
      // Remember to use the posedge of the clock
      @(posedge vif.clk iff (vif.valid && vif.ready));

      // Sample data
      trans.addr = vif.addr;
      trans.data = vif.data;
      trans.write_enable = vif.write_enable;
      trans.id = vif.id;

      `uvm_info("MON", $sformatf("Observed transaction: %s", trans.convert2string()), UVM_HIGH)

      // TODO 4: Broadcast the transaction using the analysis port
      // Hint: call the write() method
      item_collected_port.write(trans);

    end
  endtask
endclass
