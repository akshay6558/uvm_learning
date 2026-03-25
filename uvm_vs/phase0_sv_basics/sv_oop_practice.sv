// Phase 0 Practice: SystemVerilog OOP, Data Structures, and Copying

module sv_oop_practice;

  // ------------------------------------------------------------------------
  // PART 1: Object-Oriented Programming (Classes & Polymorphism)
  // ------------------------------------------------------------------------

  // TODO 1: Create a base class called 'Transaction'
  // - Add a property 'int id'
  // - Add a property 'int addr'
  // - Add a virtual function 'void display()' that prints "Transaction ID: <id>, Addr: <addr>"


  // TODO 2: Create a derived class called 'WriteTransaction' that extends 'Transaction'
  // - Add a property 'int data'
  // - Override the 'display()' function to print "WriteTransaction ID: <id>, Addr: <addr>, Data: <data>"


  // ------------------------------------------------------------------------
  // PART 2: Advanced Data Structures (Queues & Associative Arrays)
  // ------------------------------------------------------------------------

  // TODO 3: Declare a queue of integers called 'tx_queue'


  // TODO 4: Declare an associative array of strings indexed by integers called 'memory_map'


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
    // - Copy 'num_agents'
    // - Create a NEW Config object and copy 'mode' from the source 'cfg'
    function void deep_copy(Environment src);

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
    // Observe which function is actually called (it should be WriteTransaction's display)


    // --- Test Part 2: Data Structures ---
    $display("\n--- Part 2: Data Structures Test ---");
    // TODO 7: Push three values (10, 20, 30) into 'tx_queue'


    // TODO 8: Pop the first value from 'tx_queue' and print it


    // TODO 9: Add two entries to 'memory_map':
    // index 32'h0000_0000 = "ROM"
    // index 32'h4000_0000 = "RAM"


    // TODO 10: Check if index 32'h4000_0000 exists in 'memory_map'. If it does, print its value.


    // --- Test Part 3: Deep Copy ---
    $display("\n--- Part 3: Deep Copy Test ---");
    begin
      Environment env1, env2;
      env1 = new();
      env1.num_agents = 2;
      env1.cfg.mode = 1;

      env2 = new();
      // TODO 11: Use your 'deep_copy' function to copy 'env1' into 'env2'


      // Modify env1 to ensure env2 is a deep copy
      env1.cfg.mode = 99;

      if (env2.cfg.mode == 1)
        $display("Deep copy successful! env2.cfg.mode is %0d (expected 1)", env2.cfg.mode);
      else
        $display("Deep copy FAILED! env2.cfg.mode is %0d (expected 1)", env2.cfg.mode);
    end

  end

endmodule
