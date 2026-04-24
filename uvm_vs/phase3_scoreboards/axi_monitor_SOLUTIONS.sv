//==============================================================================
// File: axi_monitor_SOLUTIONS.sv
// Description: AXI Transaction Monitor (SOLUTIONS)
//==============================================================================

class axi_monitor extends uvm_monitor;

  //----------------------------------------------------------------------------
  // TODO 1: Declare an analysis port to broadcast transactions
  //----------------------------------------------------------------------------
  uvm_analysis_port #(axi_seq_item) item_collected_port;

  // Virtual interface handle
  virtual axi_if vif;

  `uvm_component_utils(axi_monitor)

  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //----------------------------------------------------------------------------
    // TODO 2: Create the analysis port
    //----------------------------------------------------------------------------
    item_collected_port = new("item_collected_port", this);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".vif"});
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item tr;

    forever begin
      //----------------------------------------------------------------------------
      // TODO 3: Wait for a valid transaction on the bus
      //----------------------------------------------------------------------------
      @(posedge vif.clk iff (vif.valid === 1'b1 && vif.ready === 1'b1));

      // Create a new transaction object
      tr = axi_seq_item::type_id::create("tr");

      //----------------------------------------------------------------------------
      // TODO 4: Sample the bus signals into the transaction object and broadcast
      //----------------------------------------------------------------------------
      tr.addr         = vif.addr;
      tr.data         = vif.wdata; // Assuming write data for this simple example
      tr.write_enable = vif.we;
      tr.burst_length = vif.burst_len;

      item_collected_port.write(tr);

      `uvm_info(get_type_name(), $sformatf("Monitor sampled transaction: %s", tr.convert2string()), UVM_HIGH)
    end
  endtask

endclass
