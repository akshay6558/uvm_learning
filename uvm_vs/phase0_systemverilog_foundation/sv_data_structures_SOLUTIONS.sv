`timescale 1ns/1ps

module sv_data_structures;

  // =========================================================================
  // TOPIC: Queues, Dynamic Arrays, Associative Arrays
  // =========================================================================

  initial begin
    // 1. Dynamic Array
    int dyn_arr[];

    // SOLUTION 1
    dyn_arr = new[5];
    foreach(dyn_arr[i]) dyn_arr[i] = (i+1)*10;

    // SOLUTION 2
    dyn_arr = new[8](dyn_arr); // Resize while keeping existing

    // 2. Queue
    int q[$];
    int popped_val;

    // SOLUTION 3
    q.push_back(1);
    q.push_back(2);
    q.push_back(3);

    // SOLUTION 4
    q.insert(1, 99);

    // SOLUTION 5
    popped_val = q.pop_front();
    $display("Popped from queue: %0d", popped_val);

    // 3. Associative Array
    // SOLUTION 6
    string mem_map[int];

    // SOLUTION 7
    mem_map[32'h00] = "Config";
    mem_map[32'h100] = "Status";

    // SOLUTION 8
    foreach(mem_map[i]) begin
      $display("MemMap[0x%0h] = %s", i, mem_map[i]);
    end

  end

endmodule
