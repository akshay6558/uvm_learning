// AXI Monitor Template
// TODO 1: Declare the analysis port for broadcasting transactions
// TODO 2: Create the analysis port in the build_phase
// TODO 3: Implement the run_phase to observe signals and broadcast via the analysis port

class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // Virtual interface handle
  virtual axi_if vif;

  // TODO 1: Declare a uvm_analysis_port parameterized with axi_seq_item
  // uvm_analysis_port #(axi_seq_item) item_collected_port;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 2: Instantiate the analysis port
    // item_collected_port = new("item_collected_port", this);

    // Get the virtual interface from the config_db
    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NO_VIF", {"virtual interface must be set for: ", get_full_name(), ".vif"});
    end
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item captured_item;

    // TODO 3: Implement the logic to monitor the bus
    // Hint: Use a forever loop, wait for clock edges, and observe valid/ready handshakes.
    // When a complete transaction is observed:
    //   1. Create captured_item
    //   2. Populate its fields from vif signals
    //   3. item_collected_port.write(captured_item);

  endtask

endclass
