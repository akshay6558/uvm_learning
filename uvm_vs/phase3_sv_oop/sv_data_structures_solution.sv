// SystemVerilog Data Structures Solution File
// Topic: Queues, Dynamic Arrays, and Associative Arrays

module test_data_structures;

  // --- Dynamic Arrays ---
  // Solution 1: Declare a dynamic array of integers named 'dyn_arr'
  int dyn_arr[];

  // --- Queues ---
  // Solution 2: Declare a queue of strings named 'msg_queue'
  string msg_queue[$];

  // --- Associative Arrays ---
  // Solution 3: Declare an associative array of logic [31:0] indexed by logic [31:0] named 'mem_map'
  logic [31:0] mem_map[logic [31:0]];

  initial begin
    $display("--- Testing Dynamic Arrays ---");
    // Solution 4: Allocate 'dyn_arr' to have 5 elements
    dyn_arr = new[5];

    // Solution 5: Initialize the elements
    foreach(dyn_arr[i]) begin
      dyn_arr[i] = (i + 1) * 10; // 10, 20, 30, 40, 50
    end
    $display("Initial dyn_arr: %p", dyn_arr);

    // Solution 6: Resize 'dyn_arr' to 7 elements, KEEPING the previous 5 elements
    dyn_arr = new[7](dyn_arr);
    dyn_arr[5] = 60;
    dyn_arr[6] = 70;
    $display("Resized dyn_arr: %p", dyn_arr);


    $display("\n--- Testing Queues ---");
    // Solution 7: Push to the back of 'msg_queue'
    msg_queue.push_back("Start");
    msg_queue.push_back("Middle");
    msg_queue.push_back("End");

    // Solution 8: Push to the FRONT of the queue
    msg_queue.push_front("Very First");
    $display("Queue after pushes: %p", msg_queue);

    // Solution 9: Pop the first element and print it
    begin
      string popped_msg = msg_queue.pop_front();
      $display("Popped from front: %s", popped_msg);
    end

    // Solution 10: Insert "Almost End" at index 2
    msg_queue.insert(2, "Almost End");
    $display("Queue after insert: %p", msg_queue);


    $display("\n--- Testing Associative Arrays ---");
    // Solution 11: Write values to addresses
    mem_map[32'h1000] = 32'hDEADBEEF;
    mem_map[32'h2000] = 32'hCAFEBABE;
    mem_map[32'h3000] = 32'h12345678;

    // Solution 12: Check if address exists
    if (mem_map.exists(32'h2000)) begin
      $display("Address 32'h2000 exists! Value: %h", mem_map[32'h2000]);
    end else begin
      $display("Address 32'h2000 does not exist.");
    end

    // Solution 13: Iterate through all elements
    $display("Memory Map Contents:");
    foreach(mem_map[addr]) begin
      $display("  Addr: %h, Data: %h", addr, mem_map[addr]);
    end

  end
endmodule
