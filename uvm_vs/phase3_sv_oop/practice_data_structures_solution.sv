// Phase 3: Data Structures Solution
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
    int my_fifo[$];
    my_fifo.push_back(10);
    my_fifo.push_back(20);
    my_fifo.push_back(30);

    $display("Popped: %0d", my_fifo.pop_front()); // 10

    // Popping an empty queue returns the default value (0 for int) and issues a warning.
    // my_fifo.delete(); // Empty it
    // $display("Empty pop: %0d", my_fifo.pop_front()); // Warning + 0

    // --------------------------------------------------------------------
    // TODO 2: Dynamic Arrays (Payloads)
    // - Declare a dynamic array of bytes named 'payload'
    // - Allocate space for 4 elements and assign them hex values (e.g., DE, AD, BE, EF)
    // - Display the size of the array
    // - Resize the array to 8 elements, preserving the old ones!
    // --------------------------------------------------------------------
    byte payload[];
    payload = new[4];
    payload = '{8'hDE, 8'hAD, 8'hBE, 8'hEF};

    $display("Size: %0d", payload.size());

    // Resize, keeping old data
    payload = new[8](payload);
    $display("New Size: %0d", payload.size());

    // --------------------------------------------------------------------
    // TODO 3: Associative Arrays (Sparse Memory)
    // - Declare an associative array named 'memory' where keys are bit[31:0] and values are bit[7:0]
    // - Write the value 8'hAA to address 32'h0000_1000
    // - Write the value 8'hBB to address 32'hFFFF_E000
    // - Check if address 32'h0000_1000 exists in the array and display its value if it does.
    // --------------------------------------------------------------------
    bit [7:0] memory [bit[31:0]];

    memory[32'h0000_1000] = 8'hAA;
    memory[32'hFFFF_E000] = 8'hBB;

    if (memory.exists(32'h0000_1000)) begin
      $display("Memory at 0x1000 is %h", memory[32'h0000_1000]);
    end else begin
      $display("Memory at 0x1000 not initialized.");
    end

  end
endmodule
