// axi_monitor_integration.sv
// Goal: Update a basic monitor to use an analysis port to broadcast observed transactions

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  virtual axi_if vif;

  // TODO 1: Declare an analysis port for broadcasting 'axi_seq_item' transactions.
  // Name it 'item_collected_port'.
  // uvm_analysis_port#(_____________) item_collected_port;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2: Instantiate the analysis port
    // item_collected_port = new(______________________);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "virtual interface must be set for: vif")
    end
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;
    forever begin
      item = axi_seq_item::type_id::create("item");

      // Wait for valid transaction on interface
      @(posedge vif.clk iff (vif.valid && vif.ready));

      // Sample the interface
      item.addr = vif.addr;
      item.write_enable = vif.write_enable;
      if (item.write_enable) begin
         item.wdata = vif.wdata;
      end else begin
         item.rdata = vif.rdata;
      end

      `uvm_info("MON", $sformatf("Observed transaction: Addr=0x%0h, WE=%0b", item.addr, item.write_enable), UVM_HIGH)

      // TODO 3: Broadcast the sampled 'item' using the analysis port.
      // Use the appropriate non-blocking method.
      // _________________________________________;
    end
  endtask

endclass
