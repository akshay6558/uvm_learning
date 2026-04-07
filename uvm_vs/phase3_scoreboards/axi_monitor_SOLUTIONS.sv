//==============================================================================
// File: axi_monitor_SOLUTIONS.sv
// Description: Complete solution for AXI Monitor implementation
//==============================================================================

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual Interface
  virtual axi_if vif;

  //----------------------------------------------------------------------------
  // SOLUTION 1: Declare an Analysis Port
  //----------------------------------------------------------------------------
  uvm_analysis_port#(axi_seq_item) item_collected_port;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Get virtual interface
    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "Virtual interface not found in monitor!")

    //----------------------------------------------------------------------------
    // SOLUTION 2: Instantiate the Analysis Port
    //----------------------------------------------------------------------------
    item_collected_port = new("item_collected_port", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item collected_item;

    `uvm_info(get_type_name(), "Monitor started", UVM_LOW)

    forever begin
      // Wait for next clock edge
      @(posedge vif.clk);

      //----------------------------------------------------------------------------
      // SOLUTION 3: Monitor logic (Simplified Write Example)
      // In a real AXI monitor, you'd monitor independent channels concurrently.
      // This is a simplified example looking for a completed write handshake.
      //----------------------------------------------------------------------------
      if (vif.awvalid && vif.awready && vif.wvalid && vif.wready) begin
        collected_item = axi_seq_item::type_id::create("collected_item");

        collected_item.write_enable = 1'b1;
        collected_item.addr = vif.awaddr;
        collected_item.data = vif.wdata;

        `uvm_info(get_type_name(), $sformatf("Monitor Collected Write: Addr=0x%0h Data=0x%0h", collected_item.addr, collected_item.data), UVM_HIGH)

        //----------------------------------------------------------------------------
        // SOLUTION 4: Write to Analysis Port
        //----------------------------------------------------------------------------
        item_collected_port.write(collected_item);
      end

      // (You would add similar logic for Read transactions here)
    end
  endtask
endclass
