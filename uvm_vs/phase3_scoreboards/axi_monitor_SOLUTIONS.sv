//==============================================================================
// File: axi_monitor_SOLUTIONS.sv
// Description: AXI Monitor with TLM Analysis Port (SOLUTION)
//==============================================================================

class axi_monitor extends uvm_monitor;

  //----------------------------------------------------------------------------
  // TODO 1: Declare a uvm_analysis_port parameterized with axi_seq_item
  // Name it 'item_collected_port'
  //----------------------------------------------------------------------------

  uvm_analysis_port #(axi_seq_item) item_collected_port;


  `uvm_component_utils(axi_monitor)

  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //--------------------------------------------------------------------------
    // TODO 2: Create the analysis port using the new() constructor
    //--------------------------------------------------------------------------

    item_collected_port = new("item_collected_port", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      item = axi_seq_item::type_id::create("item");

      // Assume collect_transaction() populates 'item' from virtual interface
      collect_transaction(item);

      //------------------------------------------------------------------------
      // TODO 3: Broadcast the transaction via the analysis port.
      // IMPORTANT: Remember to clone the item before writing!
      //------------------------------------------------------------------------

      begin
        axi_seq_item cloned_item;
        $cast(cloned_item, item.clone());
        item_collected_port.write(cloned_item);
      end

    end
  endtask

  // Dummy implementation for the example
  task collect_transaction(axi_seq_item item);
      #10; // Wait for transaction
  endtask

endclass
