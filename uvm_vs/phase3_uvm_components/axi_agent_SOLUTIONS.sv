// axi_agent_SOLUTIONS.sv
// Solution File: UVM Agent (Active vs Passive)

class axi_agent extends uvm_agent;
  `uvm_component_utils(axi_agent)

  // Solution 1
  axi_driver    drv;
  axi_sequencer sqr;
  axi_monitor   mon;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Solution 2
    mon = axi_monitor::type_id::create("mon", this);

    // Solution 3
    if (get_is_active() == UVM_ACTIVE) begin
      drv = axi_driver::type_id::create("drv", this);
      sqr = axi_sequencer::type_id::create("sqr", this);
    end
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // Solution 4
    if (get_is_active() == UVM_ACTIVE) begin
      drv.seq_item_port.connect(sqr.seq_item_export);
    end
  endfunction
endclass
