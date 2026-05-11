// SystemVerilog Data Structures Solutions

module test_data_structures;

  // --- Dynamic Arrays ---
  // SOLUTION 1: Declare a dynamic array of 8-bit integers named 'dyn_arr'
  byte dyn_arr[];

  // --- Queues ---
  // SOLUTION 2: Declare a queue of strings named 'str_queue'
  string str_queue[$];

  // --- Associative Arrays ---
  // SOLUTION 3: Declare an associative array of 32-bit integers, indexed by strings, named 'assoc_arr'
  int unsigned assoc_arr[string];

  initial begin
    $display("--- Dynamic Array Practice ---");
    // SOLUTION 4: Allocate 'dyn_arr' to hold 5 elements and initialize them
    dyn_arr = new[5];
    dyn_arr = '{10, 20, 30, 40, 50}; // Array literal assignment

    // SOLUTION 5: Iterate through 'dyn_arr' using a foreach loop and print
    foreach (dyn_arr[i]) begin
      $display("dyn_arr[%0d] = %0d", i, dyn_arr[i]);
    end

    $display("\n--- Queue Practice ---");
    // SOLUTION 6: Push "apple", "banana", and "cherry" to the back
    str_queue.push_back("apple");
    str_queue.push_back("banana");
    str_queue.push_back("cherry");

    // SOLUTION 7: Insert "orange" at index 1
    str_queue.insert(1, "orange");

    // SOLUTION 8: Pop the front element and print it
    begin
      string popped = str_queue.pop_front();
      $display("Popped from front: %s", popped);
    end

    // SOLUTION 9: Print the entire remaining queue
    $display("Remaining Queue: %p", str_queue);

    $display("\n--- Associative Array Practice ---");
    // SOLUTION 10: Add entries to 'assoc_arr'
    assoc_arr["addr_a"] = 32'h100;
    assoc_arr["addr_b"] = 32'h200;

    // SOLUTION 11: Check if "addr_c" exists
    if (assoc_arr.exists("addr_c")) begin
      $display("addr_c exists with value %0h", assoc_arr["addr_c"]);
    end else begin
      $display("addr_c does NOT exist in the array.");
    end

    // SOLUTION 12: Iterate through 'assoc_arr' and print
    foreach (assoc_arr[key]) begin
      $display("assoc_arr[%s] = 0x%0h", key, assoc_arr[key]);
    end

    $display("Test finished.");
  end
endmodule
