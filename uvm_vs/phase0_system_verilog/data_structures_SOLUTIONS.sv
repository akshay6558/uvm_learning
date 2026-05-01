// SystemVerilog Data Structures Solutions

module test;
  // 1. Dynamic Arrays
  // TODO 1: Declare a dynamic array of integers named 'dyn_arr'
  int dyn_arr[];

  // 2. Queues
  // TODO 2: Declare a queue of strings named 'msg_q'
  string msg_q[$];

  // 3. Associative Arrays
  // TODO 3: Declare an associative array named 'mem'
  // Data type: bit [31:0], Index type: bit [31:0]
  bit [31:0] mem [bit [31:0]];

  initial begin
    // Dynamic Array Operations
    // TODO 4: Allocate dyn_arr to hold 5 elements
    dyn_arr = new[5];

    // TODO 5: Initialize dyn_arr with values {10, 20, 30, 40, 50}
    dyn_arr = '{10, 20, 30, 40, 50};

    // Queue Operations
    // TODO 6: Push "Hello" to the back of msg_q
    msg_q.push_back("Hello");

    // TODO 7: Push "World" to the front of msg_q
    msg_q.push_front("World");

    // TODO 8: Pop and print the back element of msg_q
    $display("Popped from back: %s", msg_q.pop_back()); // Should print "Hello"


    // Associative Array Operations
    // TODO 9: Store 32'hDEADBEEF at index 32'h1000 in 'mem'
    mem[32'h1000] = 32'hDEADBEEF;

    // TODO 10: Store 32'hCAFEBAbe at index 32'h2000 in 'mem'
    mem[32'h2000] = 32'hCAFEBABE;

    // TODO 11: Check if index 32'h1000 exists in 'mem' and print a message
    if (mem.exists(32'h1000)) begin
      $display("Index 1000 exists, value: %0h", mem[32'h1000]);
    end
  end
endmodule