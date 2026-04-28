module sv_data_structs_practice;

  initial begin
    // ==========================================
    // 1. Queues (FIFO behavior)
    // ==========================================
    int my_queue[$];
    int q_val;

    // TODO 1: Push the values 10, 20, 30 to the back of the queue


    // TODO 2: Pop the front value of the queue and store it in q_val, then print it



    // ==========================================
    // 2. Dynamic Arrays
    // ==========================================
    int dyn_arr[];

    // TODO 3: Allocate the dynamic array to hold 5 elements


    // TODO 4: Initialize the array with values 0, 1, 2, 3, 4


    // TODO 5: Resize the array to hold 10 elements, KEEPING the existing 5 elements


    // ==========================================
    // 3. Associative Arrays (Sparse memory)
    // ==========================================
    // TODO 6: Declare an associative array named 'sparse_mem'
    // The keys should be 32-bit integers, and values 8-bit integers.


    // TODO 7: Assign the value 8'hAA to the key 32'hFFFF_0000
    // Assign the value 8'hBB to the key 32'h0000_1234


    // TODO 8: Check if key 32'hFFFF_0000 exists using the .exists() method.
    // If so, print its value.


  end

endmodule
