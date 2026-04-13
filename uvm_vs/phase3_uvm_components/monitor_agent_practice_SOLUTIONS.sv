// ==============================================================================
// UVM Monitor and Agent Practice - SOLUTIONS
// ==============================================================================
import uvm_pkg::*;
`include "uvm_macros.svh"

class my_item extends uvm_sequence_item;
  `uvm_object_utils(my_item)
  logic [31:0] data;

  function new(string name = "my_item");
    super.new(name);
  endfunction
endclass

class my_monitor extends uvm_monitor;
  `uvm_component_utils(my_monitor)

  // TODO 1: Declare a uvm_analysis_port parameterised by 'my_item' called 'ap'
  uvm_analysis_port#(my_item) ap;

  function new(string name = "my_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Instantiate the analysis port 'ap'
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_item item;
    // ... logic to observe interface ...
    item = my_item::type_id::create("item");
    item.data = 32'hDEADBEEF;

    // TODO 3: Write the observed 'item' to the analysis port
    ap.write(item);
  endtask
endclass

// Assuming my_driver and my_sequencer are defined elsewhere
class my_driver extends uvm_driver#(my_item); `uvm_component_utils(my_driver) function new(string n="d", uvm_component p=null); super.new(n,p); endfunction endclass
class my_sequencer extends uvm_sequencer#(my_item); `uvm_component_utils(my_sequencer) function new(string n="s", uvm_component p=null); super.new(n,p); endfunction endclass

class my_full_agent extends uvm_agent;
  `uvm_component_utils(my_full_agent)

  my_driver    driver;
  my_sequencer sequencer;
  my_monitor   monitor;

  function new(string name = "my_full_agent", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Monitor is always built
    monitor = my_monitor::type_id::create("monitor", this);

    // TODO 4: Conditionally build the driver and sequencer ONLY if the agent is active
    // Hint: Use the built-in 'is_active' variable which is of type uvm_active_passive_enum
    if (is_active == UVM_ACTIVE) begin
      driver    = my_driver::type_id::create("driver", this);
      sequencer = my_sequencer::type_id::create("sequencer", this);
    end
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO 5: Conditionally connect the driver's seq_item_port to the sequencer's seq_item_export ONLY if the agent is active
    if (is_active == UVM_ACTIVE) begin
      driver.seq_item_port.connect(sequencer.seq_item_export);
    end
  endfunction
endclass
