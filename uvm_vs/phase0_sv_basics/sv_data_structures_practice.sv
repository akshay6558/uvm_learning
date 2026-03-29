// =========================================================================
// SYSTEMVERILOG DATA STRUCTURES PRACTICE
// =========================================================================
// Description: Hands-on exercises for Queues, Dynamic Arrays, and
// Associative Arrays in SystemVerilog.
// =========================================================================

module tb_data_structures_practice;

  initial begin
    $display("=== Starting Data Structures Practice ===");

    // -------------------------------------------------------------------------
    // EXERCISE 1: Queues
    // -------------------------------------------------------------------------

    // TODO 1: Declare a queue of integers named `my_queue`.

    // TODO 2: Use queue methods to add values `10`, `20`, `30` to the back of the queue.

    // TODO 3: Extract the first element and store it in an integer variable `first_val`.
    //         Then display both `first_val` and the current size of `my_queue`.


    // -------------------------------------------------------------------------
    // EXERCISE 2: Dynamic Arrays
    // -------------------------------------------------------------------------

    // TODO 4: Declare a dynamic array of 8-bit logic vectors named `dyn_array`.

    // TODO 5: Allocate memory for 5 elements.

    // TODO 6: Assign random values to all 5 elements using a loop.

    // TODO 7: Resize the array to hold 10 elements while keeping the previous 5 values intact.
    //         (Hint: `dyn_array = new[10](dyn_array);`)


    // -------------------------------------------------------------------------
    // EXERCISE 3: Associative Arrays (Memory Modeling)
    // -------------------------------------------------------------------------

    // Associative arrays are sparse and perfect for modeling memory.
    // The key is the address, and the value is the data.

    // TODO 8: Declare an associative array named `mem` that stores 32-bit data
    //         and uses 32-bit addresses as keys.

    // TODO 9: Write data `32'hAAAA_BBBB` to address `32'h1000`.
    //         Write data `32'hDEAD_BEEF` to address `32'h2000`.

    // TODO 10: Check if address `32'h1000` exists using the `exists()` method.
    //          If it does, read and display the data.


    $display("=== End of Data Structures Practice ===");
  end

endmodule
