`include "uvm_macros.svh"
import uvm_pkg::*;

class axi_monitor_tlm extends uvm_monitor;
  `uvm_component_utils(axi_monitor_tlm)

  // TODO 1: Declare a uvm_analysis_port parameterized with axi_seq_item
  // Name the port 'ap'
  uvm_analysis_port#(axi_seq_item) ap;

  function new(string name = "axi_monitor_tlm", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Instantiate the analysis port 'ap' using new()
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item tx;
    forever begin
      // Simulate waiting for a transaction on the bus
      #10;
      tx = axi_seq_item::type_id::create("tx");
      assert(tx.randomize());

      uvm_info("MON", $sformatf("Observed transaction on bus: Addr=0x%0x", tx.addr), UVM_LOW)

      // TODO 3: Broadcast the transaction 'tx' through the analysis port
      ap.write(tx);
    end
  endtask
endclass