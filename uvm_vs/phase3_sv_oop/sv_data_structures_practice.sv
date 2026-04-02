// SystemVerilog Data Structures Practice File
// Topic: Queues, Dynamic Arrays, and Associative Arrays

module test_data_structures;

  // --- Dynamic Arrays ---
  // TODO 1: Declare a dynamic array of integers named 'dyn_arr'

  // --- Queues ---
  // TODO 2: Declare a queue of strings named 'msg_queue'

  // --- Associative Arrays ---
  // TODO 3: Declare an associative array of logic [31:0] indexed by logic [31:0] named 'mem_map'

  initial begin
    $display("--- Testing Dynamic Arrays ---");
    // TODO 4: Allocate 'dyn_arr' to have 5 elements

    // TODO 5: Initialize the elements with values 10, 20, 30, 40, 50

    // TODO 6: Resize 'dyn_arr' to 7 elements, KEEPING the previous 5 elements
    // Assign values 60 and 70 to the new elements


    $display("\n--- Testing Queues ---");
    // TODO 7: Push "Start", "Middle", "End" to the back of 'msg_queue'

    // TODO 8: Push "Very First" to the FRONT of the queue

    // TODO 9: Pop the first element and print it

    // TODO 10: Insert "Almost End" at index 2


    $display("\n--- Testing Associative Arrays ---");
    // TODO 11: Write value 32'hDEADBEEF to address 32'h1000 in 'mem_map'
    // Write value 32'hCAFEBABE to address 32'h2000
    // Write value 32'h12345678 to address 32'h3000

    // TODO 12: Check if address 32'h2000 exists using the .exists() method
    // If it does, print its value.

    // TODO 13: Iterate through all elements in 'mem_map' and print their address and value
    // Hint: Use foreach

  end
endmodule
