// ==============================================================================
// SystemVerilog Data Structures Practice
// ==============================================================================

module test_data_structs;

  // TODO 1: Declare a queue of ints called 'int_q'

  // TODO 2: Declare an associative array of logic [31:0] called 'mem'
  // indexed by logic [15:0] addresses

  // TODO 3: Declare a dynamic array of bytes called 'payload'

  initial begin
    // Queue Operations
    // - Push values 10, 20, 30 to the back of the queue
    // - Push value 5 to the front of the queue
    // - Pop the front value and print it

    // Your code here

    // Associative Array Operations
    // - Assign data 32'hAAAA_BBBB to address 16'h1000
    // - Assign data 32'hCCCC_DDDD to address 16'h2000
    // - Check if address 16'h1000 exists using the .exists() method and print the result

    // Your code here

    // Dynamic Array Operations
    // - Allocate the dynamic array 'payload' to size 4
    // - Assign random values to each element
    // - Resize the array to size 8 while keeping the old values
    // - Print the size of the array

    // Your code here
  end
endmodule
