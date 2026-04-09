// sv_data_struct_practice.sv

module sv_data_struct_practice;

  initial begin
    // ---------------------------------------------------------
    // 1. Queues
    // ---------------------------------------------------------
    $display("--- Queues ---");
    // TODO 1: Declare an integer queue named 'txn_queue'


    // TODO 2: Push the values 10, 20, and 30 to the BACK of the queue


    // TODO 3: Pop the first value from the FRONT of the queue into a variable 'val'
    // and print it.


    // ---------------------------------------------------------
    // 2. Dynamic Arrays
    // ---------------------------------------------------------
    $display("\n--- Dynamic Arrays ---");
    // TODO 4: Declare a dynamic array of integers named 'payload'


    // TODO 5: Allocate memory for 5 elements in 'payload'


    // TODO 6: Assign values [0, 1, 2, 3, 4] to the array elements using a loop


    // TODO 7: Resize 'payload' to hold 10 elements, keeping the old values!
    // (Hint: use payload = new[10](payload))


    // ---------------------------------------------------------
    // 3. Associative Arrays
    // ---------------------------------------------------------
    $display("\n--- Associative Arrays ---");
    // TODO 8: Declare an associative array named 'sparse_mem'
    // The values should be 32-bit int, and the keys should be 64-bit longint.


    // TODO 9: Write the value 32'hDEADBEEF to address 64'h0000_FFFF_0000_1111


    // TODO 10: Check if the address exists using the .exists() method.
    // If it does, print the value.


  end

endmodule