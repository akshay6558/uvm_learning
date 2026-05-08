//==============================================================================
// File: axi_monitor_SOLUTIONS.sv
// Description: SOLUTION - AXI Monitor
//==============================================================================

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  virtual axi_if vif;

  //----------------------------------------------------------------------------
  // TODO 1: Declare the Analysis Port
  //----------------------------------------------------------------------------
  uvm_analysis_port#(axi_seq_item) item_port;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "Virtual interface not found in monitor!")

    //--------------------------------------------------------------------------
    // TODO 1.1: Instantiate the analysis port
    //--------------------------------------------------------------------------
    item_port = new("item_port", this);

  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item captured_item;

    forever begin
      @(posedge vif.clk);

      if (vif.awvalid && vif.awready) begin
        captured_item = axi_seq_item::type_id::create("captured_item");

        //----------------------------------------------------------------------
        // TODO 2: Capture signals from virtual interface
        //----------------------------------------------------------------------
        captured_item.addr         = vif.awaddr;
        captured_item.write_enable = 1'b1;

        `uvm_info(get_type_name(), $sformatf("Captured Write Addr: %0h", captured_item.addr), UVM_HIGH)

        //----------------------------------------------------------------------
        // TODO 2.1: Write to analysis port
        //----------------------------------------------------------------------
        item_port.write(captured_item);

      end
    end
  endtask
endclass
