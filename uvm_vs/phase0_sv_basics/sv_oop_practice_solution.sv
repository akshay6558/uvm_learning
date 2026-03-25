// Phase 0 Practice SOLUTION: SystemVerilog OOP, Data Structures, and Copying

module sv_oop_practice_solution;

  // ------------------------------------------------------------------------
  // PART 1: Object-Oriented Programming (Classes & Polymorphism)
  // ------------------------------------------------------------------------

  // TODO 1: Create a base class called 'Transaction'
  class Transaction;
    int id;
    int addr;

    virtual function void display();
      $display("Transaction ID: %0d, Addr: %0h", id, addr);
    endfunction
  endclass

  // TODO 2: Create a derived class called 'WriteTransaction' that extends 'Transaction'
  class WriteTransaction extends Transaction;
    int data;

    function void display();
      $display("WriteTransaction ID: %0d, Addr: %0h, Data: %0h", id, addr, data);
    endfunction
  endclass


  // ------------------------------------------------------------------------
  // PART 2: Advanced Data Structures (Queues & Associative Arrays)
  // ------------------------------------------------------------------------

  // TODO 3: Declare a queue of integers called 'tx_queue'
  int tx_queue[$];

  // TODO 4: Declare an associative array of strings indexed by integers called 'memory_map'
  string memory_map[int];


  // ------------------------------------------------------------------------
  // PART 3: Copying and Cloning (Deep Copy vs Shallow Copy)
  // ------------------------------------------------------------------------

  class Config;
    int mode;
  endclass

  class Environment;
    int num_agents;
    Config cfg;

    function new();
      cfg = new();
    endfunction

    // TODO 5: Implement a 'deep_copy' function that copies another Environment object
    function void deep_copy(Environment src);
      this.num_agents = src.num_agents;
      this.cfg = new(); // Create a new object to avoid sharing handles!
      this.cfg.mode = src.cfg.mode;
    endfunction
  endclass


  // ------------------------------------------------------------------------
  // TEST BLOCK
  // ------------------------------------------------------------------------
  initial begin
    // --- Test Part 1: Polymorphism ---
    Transaction tr;
    WriteTransaction wr_tr;

    wr_tr = new();
    wr_tr.id = 1;
    wr_tr.addr = 32'h1000;
    wr_tr.data = 32'hAABB;

    tr = wr_tr; // Base handle points to derived object

    $display("--- Part 1: Polymorphism Test ---");
    // TODO 6: Call the 'display()' function using the base class handle 'tr'
    tr.display(); // Should print WriteTransaction's display() because it's virtual


    // --- Test Part 2: Data Structures ---
    $display("\n--- Part 2: Data Structures Test ---");
    // TODO 7: Push three values (10, 20, 30) into 'tx_queue'
    tx_queue.push_back(10);
    tx_queue.push_back(20);
    tx_queue.push_back(30);

    // TODO 8: Pop the first value from 'tx_queue' and print it
    $display("Popped value: %0d", tx_queue.pop_front());

    // TODO 9: Add two entries to 'memory_map'
    memory_map[32'h0000_0000] = "ROM";
    memory_map[32'h4000_0000] = "RAM";

    // TODO 10: Check if index 32'h4000_0000 exists in 'memory_map'
    if (memory_map.exists(32'h4000_0000))
      $display("Memory map at 0x40000000: %s", memory_map[32'h4000_0000]);


    // --- Test Part 3: Deep Copy ---
    $display("\n--- Part 3: Deep Copy Test ---");
    begin
      Environment env1, env2;
      env1 = new();
      env1.num_agents = 2;
      env1.cfg.mode = 1;

      env2 = new();
      // TODO 11: Use your 'deep_copy' function to copy 'env1' into 'env2'
      env2.deep_copy(env1);

      // Modify env1 to ensure env2 is a deep copy
      env1.cfg.mode = 99;

      if (env2.cfg.mode == 1)
        $display("Deep copy successful! env2.cfg.mode is %0d (expected 1)", env2.cfg.mode);
      else
        $display("Deep copy FAILED! env2.cfg.mode is %0d (expected 1)", env2.cfg.mode);
    end

  end

endmodule
