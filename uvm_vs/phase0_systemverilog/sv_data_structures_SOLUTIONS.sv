// ============================================================================
// SystemVerilog Data Structures Solutions
// ============================================================================

module sv_data_structures_solutions;

  initial begin
    // ------------------------------------------------------------------------
    // 1. Queues
    // ------------------------------------------------------------------------
    // SOLUTION 1
    int my_queue[$];

    // SOLUTION 2
    my_queue.push_back(10);
    my_queue.push_back(20);
    my_queue.push_back(30);

    // SOLUTION 3
    $display("Popped from queue: %0d", my_queue.pop_front());

    // ------------------------------------------------------------------------
    // 2. Dynamic Arrays
    // ------------------------------------------------------------------------
    // SOLUTION 4
    bit [7:0] my_dyn_array[];

    // SOLUTION 5
    my_dyn_array = new[5];

    // SOLUTION 6
    foreach(my_dyn_array[i]) begin
      my_dyn_array[i] = i + 1;
      $display("my_dyn_array[%0d] = %0d", i, my_dyn_array[i]);
    end

    // ------------------------------------------------------------------------
    // 3. Associative Arrays
    // ------------------------------------------------------------------------
    // SOLUTION 7
    int my_assoc_array[string];

    // SOLUTION 8
    my_assoc_array["apple"] = 100;
    my_assoc_array["banana"] = 200;

    // SOLUTION 9
    if (my_assoc_array.exists("apple")) begin
      $display("Apple exists with value: %0d", my_assoc_array["apple"]);
    end

    $display("Data structures practice solutions executed.");
    $finish;
  end

endmodule
