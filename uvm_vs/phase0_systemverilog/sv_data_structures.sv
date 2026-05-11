// SystemVerilog Data Structures Practice

module test_data_structures;

  // --- Dynamic Arrays ---
  // TODO 1: Declare a dynamic array of 8-bit integers named 'dyn_arr'

  // --- Queues ---
  // TODO 2: Declare a queue of strings named 'str_queue'

  // --- Associative Arrays ---
  // TODO 3: Declare an associative array of 32-bit integers, indexed by strings, named 'assoc_arr'

  initial begin
    $display("--- Dynamic Array Practice ---");
    // TODO 4: Allocate 'dyn_arr' to hold 5 elements and initialize them with values 10, 20, 30, 40, 50
    // TODO 5: Iterate through 'dyn_arr' using a foreach loop and print each element

    $display("\n--- Queue Practice ---");
    // TODO 6: Push "apple", "banana", and "cherry" to the back of 'str_queue'
    // TODO 7: Insert "orange" at index 1
    // TODO 8: Pop the front element and print it
    // TODO 9: Print the entire remaining queue

    $display("\n--- Associative Array Practice ---");
    // TODO 10: Add entries to 'assoc_arr': "addr_a" -> 32'h100, "addr_b" -> 32'h200
    // TODO 11: Check if "addr_c" exists in 'assoc_arr'. If not, print a message.
    // TODO 12: Iterate through 'assoc_arr' using a foreach loop and print keys and values.

    $display("Test finished.");
  end
endmodule
