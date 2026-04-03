// ==============================================================================
// SOLUTION: SystemVerilog Data Structures
// Objective: Work with dynamic arrays, associative arrays, and queues
// ==============================================================================

module sv_data_structures_tb;

  initial begin
    // ==========================================
    // 1. Dynamic Arrays (Size set at runtime)
    // ==========================================
    // SOLUTION 1: Declare a dynamic array
    bit [7:0] dyn_arr[];

    // SOLUTION 2: Allocate memory and initialize
    dyn_arr = new[5];
    foreach(dyn_arr[i]) dyn_arr[i] = i * 10;
    // Alternative: dyn_arr = '{0, 10, 20, 30, 40};

    // SOLUTION 3: Print size and contents
    $display("--- Dynamic Array ---");
    $display("Size: %0d", dyn_arr.size());
    foreach(dyn_arr[i]) $display("dyn_arr[%0d] = %0d", i, dyn_arr[i]);


    // ==========================================
    // 2. Queues (FIFO/LIFO operations)
    // ==========================================
    // SOLUTION 4: Declare a queue
    int q[$];
    int val;

    // SOLUTION 5: Push back
    q.push_back(10);
    q.push_back(20);
    q.push_back(30);

    // SOLUTION 6: Push front
    q.push_front(5);

    // SOLUTION 7: Pop front
    $display("\n--- Queues ---");
    $display("Queue contents: %p", q);
    val = q.pop_front();
    $display("Popped from front: %0d", val);
    $display("Queue after pop: %p", q);


    // ==========================================
    // 3. Associative Arrays (Dictionaries/Hash maps)
    // ==========================================
    // SOLUTION 8: Declare associative array (indexed by string)
    bit [31:0] assoc_arr[string];

    // SOLUTION 9: Add elements
    assoc_arr["IDLE"] = 0;
    assoc_arr["READ"] = 1;
    assoc_arr["WRITE"] = 2;

    // SOLUTION 10: Check existence
    $display("\n--- Associative Arrays ---");
    if (assoc_arr.exists("READ")) begin
      $display("Key 'READ' exists with value: %0d", assoc_arr["READ"]);
    end else begin
      $display("Key 'READ' does not exist.");
    end

    // Iterate over associative array
    $display("All states:");
    foreach(assoc_arr[key]) begin
      $display("State %s = %0d", key, assoc_arr[key]);
    end

  end
endmodule
