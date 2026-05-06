// SystemVerilog Data Structures - SOLUTIONS

module test_data_structures;

  // TODO 1: Declare a queue of integers
  int q[$];

  // TODO 2: Declare a dynamic array of bytes
  byte d_arr[];

  // TODO 3: Declare an associative array of strings indexed by int
  string assoc_arr[int];

  initial begin
    // --- Queue Operations ---
    // TODO 4: Push to back
    q.push_back(10);
    q.push_back(20);
    q.push_back(30);

    // TODO 5: Pop front
    $display("Popped: %0d", q.pop_front());

    // TODO 6: Insert
    q.insert(1, 15);
    $display("Queue: %p", q);

    // --- Dynamic Array Operations ---
    // TODO 7: Allocate
    d_arr = new[5];

    // TODO 8: Initialize and size
    foreach(d_arr[i]) d_arr[i] = i * 2;
    $display("Dynamic Array size: %0d", d_arr.size());

    // --- Associative Array Operations ---
    // TODO 9: Add pairs
    assoc_arr[100] = "Apple";
    assoc_arr[200] = "Banana";
    assoc_arr[300] = "Cherry";

    // TODO 10: Check, print, delete
    if (assoc_arr.exists(200)) begin
      $display("Found 200: %s", assoc_arr[200]);
      assoc_arr.delete(200);
    end
  end
endmodule
