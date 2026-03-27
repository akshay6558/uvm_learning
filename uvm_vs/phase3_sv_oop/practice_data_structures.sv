// Phase 3: Data Structures Practice
// Goal: Practice using SystemVerilog dynamic arrays, queues, and associative arrays.

module practice_data_structures;

  initial begin
    // --------------------------------------------------------------------
    // TODO 1: Queues (FIFO simulation)
    // - Declare a queue of integers named 'my_fifo'
    // - Push the values 10, 20, and 30 to the BACK of the queue
    // - Pop the first value from the FRONT and display it
    // - What happens if you try to pop from an empty queue?
    // --------------------------------------------------------------------

    // Your code here...

    // --------------------------------------------------------------------
    // TODO 2: Dynamic Arrays (Payloads)
    // - Declare a dynamic array of bytes named 'payload'
    // - Allocate space for 4 elements and assign them hex values (e.g., DE, AD, BE, EF)
    // - Display the size of the array
    // - Resize the array to 8 elements, preserving the old ones!
    // --------------------------------------------------------------------

    // Your code here...

    // --------------------------------------------------------------------
    // TODO 3: Associative Arrays (Sparse Memory)
    // - Declare an associative array named 'memory' where keys are bit[31:0] and values are bit[7:0]
    // - Write the value 8'hAA to address 32'h0000_1000
    // - Write the value 8'hBB to address 32'hFFFF_E000
    // - Check if address 32'h0000_1000 exists in the array and display its value if it does.
    // --------------------------------------------------------------------

    // Your code here...

  end
endmodule
