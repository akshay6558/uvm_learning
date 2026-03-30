module sv_data_structs_practice;

  initial begin
    // 1. Queues
    // TODO: Declare a queue of integers 'my_queue'

    // TODO: Push the values 10, 20, and 30 to the back of the queue

    // TODO: Push the value 5 to the front of the queue

    // TODO: Pop the front value and store it in an 'int' variable 'first_val'

    // TODO: Print the size of the queue and the value of 'first_val'

    // 2. Dynamic Arrays
    // TODO: Declare a dynamic array of bytes 'my_dyn_array'

    // TODO: Allocate 4 elements to the array and assign them values {8'hAA, 8'hBB, 8'hCC, 8'hDD}

    // TODO: Resize the array to 6 elements while preserving the existing values

    // TODO: Assign values to the new elements (index 4 and 5)

    // TODO: Iterate over the array using a 'foreach' loop and print the values

    // 3. Associative Arrays
    // TODO: Declare an associative array 'mem' where the index is a 32-bit bit vector and the value is a byte

    // TODO: Assign the value 8'hFF to address 32'h0000_1000
    // TODO: Assign the value 8'hEE to address 32'hFFFF_E000

    // TODO: Check if an entry exists at address 32'h0000_2000 and print a message if it does not

    // TODO: Use the 'first' and 'next' methods to iterate over 'mem' and print the index and value
  end

endmodule