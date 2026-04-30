class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare an analysis implementation port
  // Hint: uvm_analysis_imp #(transaction_type, component_type) port_name;


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO 2: Create the analysis implementation port

  endfunction

  // TODO 3: Implement the write method for the analysis port
  // Hint: virtual function void write(axi_seq_item t);
  // Compare expected vs actual data here (for this exercise, just print the received transaction)


endclass
