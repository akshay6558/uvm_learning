module sv_data_structs_practice_SOLUTIONS;

  initial begin
    // ==========================================
    // 1. Queues (FIFO behavior)
    // ==========================================
    int my_queue[$];
    int q_val;

    // TODO 1: Push the values 10, 20, 30 to the back of the queue
    my_queue.push_back(10);
    my_queue.push_back(20);
    my_queue.push_back(30);

    // TODO 2: Pop the front value of the queue and store it in q_val, then print it
    q_val = my_queue.pop_front();
    $display("Popped value: %0d", q_val); // Should be 10

    // ==========================================
    // 2. Dynamic Arrays
    // ==========================================
    int dyn_arr[];

    // TODO 3: Allocate the dynamic array to hold 5 elements
    dyn_arr = new[5];

    // TODO 4: Initialize the array with values 0, 1, 2, 3, 4
    foreach(dyn_arr[i]) begin
      dyn_arr[i] = i;
    end

    // TODO 5: Resize the array to hold 10 elements, KEEPING the existing 5 elements
    dyn_arr = new[10](dyn_arr);

    // ==========================================
    // 3. Associative Arrays (Sparse memory)
    // ==========================================
    // TODO 6: Declare an associative array named 'sparse_mem'
    // The keys should be 32-bit integers, and values 8-bit integers.
    bit [7:0] sparse_mem [int];

    // TODO 7: Assign the value 8'hAA to the key 32'hFFFF_0000
    // Assign the value 8'hBB to the key 32'h0000_1234
    sparse_mem[32'hFFFF_0000] = 8'hAA;
    sparse_mem[32'h0000_1234] = 8'hBB;

    // TODO 8: Check if key 32'hFFFF_0000 exists using the .exists() method.
    // If so, print its value.
    if (sparse_mem.exists(32'hFFFF_0000)) begin
      $display("Value at FFFF_0000: %0h", sparse_mem[32'hFFFF_0000]);
    end

  end

endmodule
