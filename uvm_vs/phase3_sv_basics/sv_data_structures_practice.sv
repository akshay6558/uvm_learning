// Data Structures Practice

module tb_data_structs;

  // TODO 1: Declare a queue of strings called 'name_q'

  // TODO 2: Declare an associative array of ints called 'mem' with an integer key

  // TODO 3: Declare a dynamic array of bytes called 'payload'

  initial begin
    // --- Queue Practice ---
    // TODO 4: Push "Alice" and "Bob" to the back of name_q

    // TODO 5: Push "Charlie" to the front of name_q

    // TODO 6: Pop the last element off name_q and print it


    // --- Associative Array Practice ---
    // TODO 7: Store the value 42 at address (key) 32'h1000 in 'mem'

    // TODO 8: Store the value 99 at address (key) 32'h2000 in 'mem'

    // TODO 9: Check if address 32'h1000 exists in 'mem'. If it does, print its value.


    // --- Dynamic Array Practice ---
    // TODO 10: Allocate the 'payload' array to hold 5 bytes

    // TODO 11: Fill the array with random data using a foreach loop and $urandom

    // TODO 12: Resize the array to hold 10 bytes, keeping the original 5 intact

  end
endmodule