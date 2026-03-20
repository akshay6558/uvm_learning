`ifndef AXI_MONITOR_SOLUTIONS_SV
`define AXI_MONITOR_SOLUTIONS_SV

//-------------------------------------------------------------------------
// Class: axi_monitor
// Description: Passive monitor that observes AXI bus and creates
//              transactions to send to the scoreboard/coverage.
//-------------------------------------------------------------------------

class axi_monitor extends uvm_monitor;

  // Register with UVM factory
  `uvm_component_utils(axi_monitor)

  // Virtual interface to access bus signals
  virtual axi_if vif;

  // TODO 1: Declare a uvm_analysis_port parameterised with axi_seq_item named 'ap'
  // ----------------------------------------------------------------------
  // SOLUTION:
  uvm_analysis_port #(axi_seq_item) ap;
  // ----------------------------------------------------------------------

  // Constructor
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  // Build Phase
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Get virtual interface from config db
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", {"Virtual interface must be set for: ", get_full_name(), ".vif"})
    end

    // TODO 2: Instantiate the analysis port 'ap'
    // ----------------------------------------------------------------------
    // SOLUTION:
    ap = new("ap", this);
    // ----------------------------------------------------------------------
  endfunction

  // Run Phase
  virtual task run_phase(uvm_phase phase);
    axi_seq_item item;

    `uvm_info(get_type_name(), "Monitor running...", UVM_LOW)

    forever begin
      // TODO 3: Create the 'item' object (make sure to do this INSIDE the loop!)
      // ----------------------------------------------------------------------
      // SOLUTION:
      item = axi_seq_item::type_id::create("item");
      // ----------------------------------------------------------------------

      // Wait for a valid handshake (simplified AXI: valid & ready)
      @(posedge vif.clk);

      if (vif.valid === 1'b1 && vif.ready === 1'b1) begin
        // TODO 4: Sample the signals from the virtual interface ('vif')
        // and assign them to the 'item' properties (addr, wdata, write_enable).
        // Then, write the 'item' to the analysis port ('ap').
        // Note: For reads, sample rdata (if applicable to your interface).
        // ----------------------------------------------------------------------
        // SOLUTION:
        item.addr = vif.addr;
        item.wdata = vif.wdata; // Write data
        item.write_enable = vif.write_enable; // R/W control

        // Wait for response if needed (Simplified: Assuming response comes back directly or on same cycle)
        // If it's a read, we sample rdata.
        if (!item.write_enable) begin
          item.rdata = vif.rdata;
        end

        ap.write(item); // Broadcast the transaction
        // ----------------------------------------------------------------------

        `uvm_info(get_type_name(), $sformatf("Sampled transaction: \n%s", item.sprint()), UVM_HIGH)
      end
    end
  endtask

endclass

`endif