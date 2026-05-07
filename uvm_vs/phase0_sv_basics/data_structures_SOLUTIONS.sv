// ====================================================================
// SystemVerilog Data Structures - Solutions File
// ====================================================================

module data_structures_test;

  initial begin
    // --------------------------------------------------------
    // 1. Queues
    // --------------------------------------------------------
    int q_data[$];
    int pop_val;

    $display("--- Queues ---");
    q_data.push_back(10);
    q_data.push_back(20);
    q_data.push_back(30);

    q_data.push_front(5);

    pop_val = q_data.pop_front();
    $display("Popped value: %0d", pop_val);

    $display("Remaining Queue elements:");
    foreach(q_data[i]) begin
      $display("  q[%0d] = %0d", i, q_data[i]);
    end

    // --------------------------------------------------------
    // 2. Dynamic Arrays
    // --------------------------------------------------------
    byte dyn_arr[];

    $display("\n--- Dynamic Arrays ---");
    dyn_arr = new[5];

    foreach(dyn_arr[i]) begin
      dyn_arr[i] = $random;
      $display("  dyn_arr[%0d] = %0h", i, dyn_arr[i]);
    end

    dyn_arr = new[10](dyn_arr); // Resize preserving old values
    $display("New array size: %0d", dyn_arr.size());

    // --------------------------------------------------------
    // 3. Associative Arrays
    // --------------------------------------------------------
    string assoc_arr[int];
    int idx;

    $display("\n--- Associative Arrays ---");
    assoc_arr[100] = "Register A";
    assoc_arr[200] = "Register B";

    if (assoc_arr.exists(100)) begin
      $display("Index 100 exists!");
    end

    if (assoc_arr.first(idx)) begin
      do begin
        $display("  Key: %0d, Value: %s", idx, assoc_arr[idx]);
      end while (assoc_arr.next(idx));
    end

  end

endmodule
