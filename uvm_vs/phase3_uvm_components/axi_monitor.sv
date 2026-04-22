// axi_monitor.sv
// Practice File: UVM Monitor

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // TODO 1: Declare a virtual interface handle 'vif' of type 'axi_if'


  // TODO 2: Declare an analysis port 'ap' parameterized to 'axi_seq_item'


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Construct the analysis port


    // TODO 4: Get the virtual interface from uvm_config_db. Throw a fatal error if not found.


  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;

    forever begin
      // TODO 5: Wait for a posedge of the clock on the virtual interface


      // TODO 6: Sample a simple handshake (valid & ready high).
      // If it's a write transaction, create an item, sample the data, and write it to the analysis port.


    end
  endtask
endclass
