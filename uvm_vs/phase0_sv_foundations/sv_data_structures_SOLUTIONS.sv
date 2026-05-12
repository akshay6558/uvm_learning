// Solution File: SystemVerilog Data Structures

module test_data_structures;

  // ==========================================
  // Dynamic Arrays
  // ==========================================
  // SOLUTION 1
  int dyn_arr[];

  // ==========================================
  // Queues
  // ==========================================
  // SOLUTION 2
  int my_queue[$];

  // ==========================================
  // Associative Arrays
  // ==========================================
  // SOLUTION 3
  bit [7:0] mem_map[bit [31:0]];

  initial begin
    $display("--- Testing Data Structures ---");

    // Dynamic Arrays Implementation
    $display("\n[Dynamic Arrays]");
    dyn_arr = new[5];
    dyn_arr = '{10, 20, 30, 40, 50};
    $display("Size of dyn_arr: %0d", dyn_arr.size());
    foreach(dyn_arr[i]) begin
      $display("dyn_arr[%0d] = %0d", i, dyn_arr[i]);
    end

    // Queues Implementation
    $display("\n[Queues]");
    my_queue.push_back(1);
    my_queue.push_back(2);
    my_queue.push_back(3);
    my_queue.push_front(0);

    $display("Popped front: %0d", my_queue.pop_front());
    $display("Queue contents:");
    foreach(my_queue[i]) begin
      $display("my_queue[%0d] = %0d", i, my_queue[i]);
    end

    // Associative Arrays Implementation
    $display("\n[Associative Arrays]");
    mem_map[32'h1000] = 8'hAA;
    mem_map[32'h2000] = 8'hBB;

    if (mem_map.exists(32'h1000)) begin
      $display("Address 0x1000 contains: 0x%0h", mem_map[32'h1000]);
    end

    $display("Iterating mem_map:");
    foreach(mem_map[addr]) begin
      $display("Address: 0x%0h, Data: 0x%0h", addr, mem_map[addr]);
    end

  end

endmodule
