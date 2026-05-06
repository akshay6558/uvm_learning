`include "uvm_macros.svh"
import uvm_pkg::*;

// TODO 1: Extend axi_predictor from uvm_subscriber parameterized with axi_seq_item
class axi_predictor extends uvm_subscriber#(axi_seq_item);
  `uvm_component_utils(axi_predictor)

  // TODO 2: Declare a uvm_analysis_port parameterized with axi_seq_item to send the expected result
  // Name the port 'expected_ap'
  uvm_analysis_port#(axi_seq_item) expected_ap;

  function new(string name = "axi_predictor", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Instantiate the 'expected_ap' port
    expected_ap = new("expected_ap", this);
  endfunction

  // TODO 4: Implement the pure virtual function 'write' required by uvm_subscriber
  // Signature: virtual function void write(axi_seq_item t);
  virtual function void write(axi_seq_item t);
    axi_seq_item expected_tx;

    // Copy the incoming transaction to create the expected one
    // Note: In a real predictor, you'd calculate responses, check memory models, etc.
    // Here, we just echo it for demonstration.
    $cast(expected_tx, t.clone());

    uvm_info("PRED", $sformatf("Generated expected transaction: Addr=0x%0x", expected_tx.addr), UVM_LOW)

    // TODO 5: Send 'expected_tx' out through 'expected_ap'
    expected_ap.write(expected_tx);
  endfunction
endclass