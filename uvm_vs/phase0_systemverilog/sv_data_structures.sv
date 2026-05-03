// ============================================================================
// SystemVerilog Data Structures Practice
// ============================================================================
// Objective: Master the usage of Queues, Dynamic Arrays, and Associative Arrays.
// ============================================================================

module sv_data_structures_practice;

  initial begin
    // ------------------------------------------------------------------------
    // 1. Queues
    // ------------------------------------------------------------------------
    // TODO 1: Declare a queue of ints named 'my_queue'.

    // TODO 2: Push the values 10, 20, 30 to the back of the queue.

    // TODO 3: Pop the front element and print it.


    // ------------------------------------------------------------------------
    // 2. Dynamic Arrays
    // ------------------------------------------------------------------------
    // TODO 4: Declare a dynamic array of bits (8-bit) named 'my_dyn_array'.

    // TODO 5: Allocate memory for 5 elements.

    // TODO 6: Assign values 1 to 5 to the array elements using a foreach loop, then print them.


    // ------------------------------------------------------------------------
    // 3. Associative Arrays
    // ------------------------------------------------------------------------
    // TODO 7: Declare an associative array of ints indexed by strings, named 'my_assoc_array'.

    // TODO 8: Assign the value 100 to index "apple" and 200 to "banana".

    // TODO 9: Check if the key "apple" exists using the 'exists()' method and print a message.


    $display("Data structures practice completed.");
    $finish;
  end

endmodule
