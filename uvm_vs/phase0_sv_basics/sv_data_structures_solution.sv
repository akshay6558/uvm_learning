// =========================================================================
// SYSTEMVERILOG DATA STRUCTURES SOLUTIONS
// =========================================================================
// Description: Solutions for the Data Structures practice exercises.
// =========================================================================

module tb_data_structures_solution;

  initial begin
    $display("=== Starting Data Structures Solutions ===");

    // -------------------------------------------------------------------------
    // EXERCISE 1: Queues
    // -------------------------------------------------------------------------
    begin
      // SOLUTION 1: Declare queue
      int my_queue[$];
      int first_val;

      // SOLUTION 2: Use queue methods to add values
      my_queue.push_back(10);
      my_queue.push_back(20);
      my_queue.push_back(30);

      $display("Queue Initial State: %p", my_queue);

      // SOLUTION 3: Extract first element and display
      first_val = my_queue.pop_front();

      $display("Extracted: %0d", first_val);
      $display("Queue Size: %0d", my_queue.size());
      $display("Queue Final State: %p\n", my_queue);
    end

    // -------------------------------------------------------------------------
    // EXERCISE 2: Dynamic Arrays
    // -------------------------------------------------------------------------
    begin
      // SOLUTION 4: Declare dynamic array
      logic [7:0] dyn_array[];

      // SOLUTION 5: Allocate memory for 5 elements
      dyn_array = new[5];

      // SOLUTION 6: Assign random values
      foreach (dyn_array[i]) begin
        dyn_array[i] = $urandom_range(0, 255);
      end

      $display("Dynamic Array (Size 5): %p", dyn_array);

      // SOLUTION 7: Resize while keeping data
      dyn_array = new[10](dyn_array);

      $display("Dynamic Array (Resized to 10): %p\n", dyn_array);
    end

    // -------------------------------------------------------------------------
    // EXERCISE 3: Associative Arrays (Memory Modeling)
    // -------------------------------------------------------------------------
    begin
      // SOLUTION 8: Declare associative array for memory modeling
      bit [31:0] mem[bit [31:0]];

      // SOLUTION 9: Write data
      mem[32'h1000] = 32'hAAAA_BBBB;
      mem[32'h2000] = 32'hDEAD_BEEF;

      $display("Memory Contents: %p", mem);

      // SOLUTION 10: Check existence and read
      if (mem.exists(32'h1000)) begin
        $display("Data at Address 0x1000: 0x%0h", mem[32'h1000]);
      end else begin
        $display("Error: Address 0x1000 not found!");
      end
    end

    $display("=== End of Data Structures Solutions ===");
  end

endmodule
