// We need an imp declaration if we plan to receive transactions from the monitor directly
`uvm_analysis_imp_decl(_monitor)

class axi_predictor extends uvm_component;
  `uvm_component_utils(axi_predictor)

  // Memory model: an associative array mapping address to data
  bit [31:0] memory [int];

  // TODO 1: Declare an analysis imp to receive transactions from the monitor
  // Use the macro suffix '_monitor' (e.g., uvm_analysis_imp_monitor)
  // Parameterize it with #(axi_seq_item, axi_predictor)


  // TODO 2: Declare an analysis port to send expected transactions to the scoreboard
  // Parameterize it with #(axi_seq_item)



  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 3: Create the imp and the port using new()


  endfunction

  // TODO 4: Implement the write_monitor function required by the imp
  // Signature: virtual function void write_monitor(axi_seq_item t);

    // TODO 4a: Create a new expected transaction (exp_tr) and copy 't' into it

    // TODO 4b: Implement the predictor logic:
    // If it's a write (t.write_enable == 1):
    //    Save t.wdata into the memory array at t.addr
    //    Set expected response (exp_tr.bresp) to 2'b00 (OKAY)
    // If it's a read (t.write_enable == 0):
    //    Check if memory.exists(t.addr). If so, set exp_tr.rdata = memory[t.addr], else 32'h0.
    //    Set expected response (exp_tr.rresp) to 2'b00 (OKAY)

    // TODO 4c: Write the expected transaction to the pred_port



endclass
