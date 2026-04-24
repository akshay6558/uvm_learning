`timescale 1ns/1ps

module sv_data_structures;

  // =========================================================================
  // TOPIC: Queues, Dynamic Arrays, Associative Arrays
  // =========================================================================

  initial begin
    // 1. Dynamic Array
    int dyn_arr[];

    // TODO 1: Allocate dyn_arr to have 5 elements, and initialize them to 10, 20, 30, 40, 50.


    // TODO 2: Resize the array to 8 elements, keeping the existing values.


    // 2. Queue
    int q[$];

    // TODO 3: Push the values 1, 2, 3 to the back of the queue.


    // TODO 4: Insert value 99 at index 1.


    // TODO 5: Pop the front element and print it.


    // 3. Associative Array
    // TODO 6: Declare an associative array of strings indexed by int, named `mem_map`.


    // TODO 7: Add these entries: Index 32'h00 -> "Config", Index 32'h100 -> "Status".


    // TODO 8: Iterate over `mem_map` using a `foreach` loop and print index and value.


  end

endmodule
