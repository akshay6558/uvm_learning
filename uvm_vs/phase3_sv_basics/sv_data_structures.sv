// ==============================================================================
// Practice: SystemVerilog Data Structures
// Objective: Work with dynamic arrays, associative arrays, and queues
// ==============================================================================

module sv_data_structures_tb;

  initial begin
    // ==========================================
    // 1. Dynamic Arrays (Size set at runtime)
    // ==========================================
    // TODO 1: Declare a dynamic array of 8-bit integers named `dyn_arr`

    // TODO 2: Allocate memory for 5 elements in `dyn_arr` and initialize them with values

    // TODO 3: Print the size of `dyn_arr` using the `.size()` method


    // ==========================================
    // 2. Queues (FIFO/LIFO operations)
    // ==========================================
    // TODO 4: Declare a queue of integers named `q`

    // TODO 5: Push values `10`, `20`, `30` to the back of the queue

    // TODO 6: Push value `5` to the front of the queue

    // TODO 7: Pop the front element and print it


    // ==========================================
    // 3. Associative Arrays (Dictionaries/Hash maps)
    // ==========================================
    // TODO 8: Declare an associative array `assoc_arr` that stores 32-bit data and is indexed by string keys

    // TODO 9: Add key-value pairs: "IDLE" -> 0, "READ" -> 1, "WRITE" -> 2

    // TODO 10: Check if the key "READ" exists using `.exists()`, and print its value if it does

  end
endmodule
