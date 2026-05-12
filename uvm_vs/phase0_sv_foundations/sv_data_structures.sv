// Practice File: SystemVerilog Data Structures

module test_data_structures;

  // ==========================================
  // Dynamic Arrays
  // ==========================================
  // TODO 1: Declare a dynamic array of integers named `dyn_arr`.
  // - Allocate 5 elements to it.
  // - Initialize it with values 10, 20, 30, 40, 50.
  // - Print the size of the array and all its elements.


  // ==========================================
  // Queues
  // ==========================================
  // TODO 2: Declare a queue of integers named `my_queue`.
  // - Push the values 1, 2, and 3 to the back of the queue.
  // - Push the value 0 to the front of the queue.
  // - Pop the first element and print it.
  // - Print the remaining elements in the queue.


  // ==========================================
  // Associative Arrays
  // ==========================================
  // TODO 3: Declare an associative array named `mem_map` that maps 32-bit addresses to 8-bit data.
  // - Write data 8'hAA to address 32'h1000.
  // - Write data 8'hBB to address 32'h2000.
  // - Check if address 32'h1000 exists in the array and print its value if it does.
  // - Iterate through the array using a `foreach` loop and print all address-data pairs.


  initial begin
    $display("--- Testing Data Structures ---");
    // Place implementation inside the initial block or wrap inside functions called here
  end

endmodule
