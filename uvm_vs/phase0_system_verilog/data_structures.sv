// SystemVerilog Data Structures Practice

module test;
  // 1. Dynamic Arrays
  // TODO 1: Declare a dynamic array of integers named 'dyn_arr'

  // 2. Queues
  // TODO 2: Declare a queue of strings named 'msg_q'

  // 3. Associative Arrays
  // TODO 3: Declare an associative array named 'mem'
  // Data type: bit [31:0], Index type: bit [31:0]

  initial begin
    // Dynamic Array Operations
    // TODO 4: Allocate dyn_arr to hold 5 elements

    // TODO 5: Initialize dyn_arr with values {10, 20, 30, 40, 50}

    // Queue Operations
    // TODO 6: Push "Hello" to the back of msg_q

    // TODO 7: Push "World" to the front of msg_q

    // TODO 8: Pop and print the back element of msg_q


    // Associative Array Operations
    // TODO 9: Store 32'hDEADBEEF at index 32'h1000 in 'mem'

    // TODO 10: Store 32'hCAFEBAbe at index 32'h2000 in 'mem'

    // TODO 11: Check if index 32'h1000 exists in 'mem' and print a message

  end
endmodule