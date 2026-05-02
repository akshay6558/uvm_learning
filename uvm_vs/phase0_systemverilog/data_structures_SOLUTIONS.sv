// SOLUTION: SystemVerilog Data Structures

module test_data_structures;

  // Dynamic Array
  int dyn_arr[];

  // Associative Array
  string assoc_arr[int];

  // Queue
  byte byte_queue[$];

  initial begin
    // --- Dynamic Array ---
    dyn_arr = new[5];
    dyn_arr = '{10, 20, 30, 40, 50};
    $display("Dynamic Array: %p", dyn_arr);

    // --- Associative Array ---
    assoc_arr[5] = "apple";
    assoc_arr[100] = "banana";

    if (assoc_arr.exists(5)) begin
      $display("Assoc Array[5] exists. Value: %s", assoc_arr[5]);
    end else begin
      $display("Assoc Array[5] does not exist.");
    end

    // --- Queue ---
    byte_queue.push_back(8'hAA);
    byte_queue.push_back(8'hBB);
    $display("Queue after push: %p", byte_queue);

    begin
      byte popped_val = byte_queue.pop_front();
      $display("Popped value: %h", popped_val);
      $display("Queue after pop: %p", byte_queue);
    end
  end

endmodule
