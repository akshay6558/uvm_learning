// Define IMP macros for master and slave connections
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO 1: Declare two analysis IMPs parameterized with axi_seq_item and this class type.
  // Name them 'master_imp' and 'slave_imp'.
  // Hint: uvm_analysis_imp_master #(...) master_imp;


  // TODO 2: Declare a queue to hold expected transactions (in-order checking).
  // Hint: axi_seq_item expected_queue[$];


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // TODO 3: Instantiate both IMPs using new()


  endfunction

  // TODO 4: Implement write_master() function
  // 1. Declare an axi_seq_item 'expected_txn'.
  // 2. Clone the incoming 'txn' into 'expected_txn' (use $cast).
  // 3. Push 'expected_txn' to the back of the expected_queue.
  // 4. Print an info message showing what was stored.
  virtual function void write_master(axi_seq_item txn);



  endfunction

  // TODO 5: Implement write_slave() function
  // 1. Check if expected_queue is empty. If it is, throw a `uvm_error and return.
  // 2. Pop the front transaction from expected_queue into a local 'expected_txn'.
  // 3. Use expected_txn.compare(txn) to check for a match.
  // 4. If they match, print an info message. If they mismatch, throw a `uvm_error.
  virtual function void write_slave(axi_seq_item txn);



  endfunction

endclass
