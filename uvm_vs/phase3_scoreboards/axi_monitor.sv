//==============================================================================
// File: axi_monitor.sv
// Description: AXI Monitor - Observes interface signals and creates transactions
// Author: [Your Name]
// Date: January 20, 2026
//==============================================================================

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  virtual axi_if vif;

  //----------------------------------------------------------------------------
  // TODO 1: Declare the Analysis Port
  // Hint: Use uvm_analysis_port parameterized with axi_seq_item
  //----------------------------------------------------------------------------

  // YOUR CODE HERE



  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "Virtual interface not found in monitor!")

    // TODO 1.1: Instantiate the analysis port
    // YOUR CODE HERE


  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item captured_item;

    forever begin
      @(posedge vif.clk);

      // Basic example: capturing a valid write address phase
      if (vif.awvalid && vif.awready) begin
        captured_item = axi_seq_item::type_id::create("captured_item");

        //----------------------------------------------------------------------
        // TODO 2: Capture signals from virtual interface into the sequence item
        // Hint: Assign vif.awaddr to captured_item.addr, and set write_enable
        //----------------------------------------------------------------------

        // YOUR CODE HERE



        `uvm_info(get_type_name(), $sformatf("Captured Write Addr: %0h", captured_item.addr), UVM_HIGH)

        // In a real monitor, we would wait to capture the data and response phases too
        // before writing to the port. For this exercise, we write it immediately.

        //----------------------------------------------------------------------
        // TODO 2.1: Write the captured item to the analysis port
        //----------------------------------------------------------------------

        // YOUR CODE HERE


      end
    end
  endtask
endclass
