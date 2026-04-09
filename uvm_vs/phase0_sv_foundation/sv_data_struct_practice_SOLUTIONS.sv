// sv_data_struct_practice_SOLUTIONS.sv

module sv_data_struct_practice_SOLUTIONS;

  initial begin
    // ---------------------------------------------------------
    // 1. Queues
    // ---------------------------------------------------------
    $display("--- Queues ---");
    // TODO 1: Declare an integer queue named 'txn_queue'
    int txn_queue[$];
    int val;

    // TODO 2: Push the values 10, 20, and 30 to the BACK of the queue
    txn_queue.push_back(10);
    txn_queue.push_back(20);
    txn_queue.push_back(30);

    // TODO 3: Pop the first value from the FRONT of the queue into a variable 'val'
    // and print it.
    val = txn_queue.pop_front();
    $display("Popped value: %0d", val);


    // ---------------------------------------------------------
    // 2. Dynamic Arrays
    // ---------------------------------------------------------
    $display("\n--- Dynamic Arrays ---");
    // TODO 4: Declare a dynamic array of integers named 'payload'
    int payload[];

    // TODO 5: Allocate memory for 5 elements in 'payload'
    payload = new[5];

    // TODO 6: Assign values [0, 1, 2, 3, 4] to the array elements using a loop
    foreach (payload[i]) begin
      payload[i] = i;
    end

    // TODO 7: Resize 'payload' to hold 10 elements, keeping the old values!
    payload = new[10](payload);
    $display("Payload size is now: %0d", payload.size());

    // ---------------------------------------------------------
    // 3. Associative Arrays
    // ---------------------------------------------------------
    $display("\n--- Associative Arrays ---");
    // TODO 8: Declare an associative array named 'sparse_mem'
    // The values should be 32-bit int, and the keys should be 64-bit longint.
    int sparse_mem[longint];

    // TODO 9: Write the value 32'hDEADBEEF to address 64'h0000_FFFF_0000_1111
    sparse_mem[64'h0000_FFFF_0000_1111] = 32'hDEADBEEF;

    // TODO 10: Check if the address exists using the .exists() method.
    // If it does, print the value.
    if (sparse_mem.exists(64'h0000_FFFF_0000_1111)) begin
      $display("Found data: %0h", sparse_mem[64'h0000_FFFF_0000_1111]);
    end

  end

endmodule