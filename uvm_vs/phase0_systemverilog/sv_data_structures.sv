// sv_data_structures.sv
// Practice File: Data Structures

module test_data_structures;

  initial begin
    // ==========================================
    // Dynamic Arrays
    // ==========================================
    // TODO 1: Declare a dynamic array of bytes named 'payload'

    // TODO 2: Allocate it to size 5 and initialize with values 1,2,3,4,5

    // TODO 3: Resize the array to size 8 while keeping the original 5 values


    // ==========================================
    // Queues
    // ==========================================
    // TODO 4: Declare a queue of integers named 'scoreboard_q'

    // TODO 5: Push the values 10, 20, 30 to the back of the queue

    // TODO 6: Pop the front value and print it


    // ==========================================
    // Associative Arrays
    // ==========================================
    // TODO 7: Declare an associative array of logic [7:0] indexed by int, named 'sparse_mem'

    // TODO 8: Write value 8'hFF to address 32'h1000 and 8'hAA to address 32'h2000

    // TODO 9: Check if address 32'h1000 exists, and if so, print its value.

  end

endmodule
