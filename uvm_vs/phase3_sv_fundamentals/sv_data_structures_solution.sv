// sv_data_structures_solution.sv

module sv_data_structures_solution;

  // ==========================================
  // TODO 1: Dynamic Arrays
  // - Declare a dynamic array of integers named 'dyn_arr'
  // - In an initial block, allocate 5 elements to it
  // - Initialize it with values 10, 20, 30, 40, 50
  // - Resize it to 10 elements while retaining the first 5
  // - Display the size of the array
  // ==========================================

  int dyn_arr[];

  initial begin
    dyn_arr = new[5];
    dyn_arr = {10, 20, 30, 40, 50}; // Or initialize element by element

    // Resize to 10, keep existing 5
    dyn_arr = new[10](dyn_arr);

    $display("Dynamic Array Size: %0d", dyn_arr.size());
  end

  // ==========================================
  // TODO 2: Queues
  // - Declare a queue of strings named 'tx_queue'
  // - Push the strings "packet_1", "packet_2", and "packet_3" to the back of the queue
  // - Push "packet_0" to the front of the queue
  // - Pop the front element and store it in a string variable 'current_tx'
  // - Print the value of 'current_tx' and the remaining contents of 'tx_queue'
  // ==========================================

  string tx_queue[$];
  string current_tx;

  initial begin
    tx_queue.push_back("packet_1");
    tx_queue.push_back("packet_2");
    tx_queue.push_back("packet_3");

    tx_queue.push_front("packet_0");

    current_tx = tx_queue.pop_front();

    $display("Current TX: %s", current_tx);
    $display("Remaining Queue: %p", tx_queue);
  end

  // ==========================================
  // TODO 3: Associative Arrays
  // - Declare an associative array named 'mem_map'
  // - The keys should be 32-bit addresses, and values should be 8-bit data
  // - Write 8'hAA to address 32'h1000
  // - Write 8'hBB to address 32'h2000
  // - Check if address 32'h1000 exists using the .exists() method
  //   - If it does, print the value stored there
  // ==========================================

  bit [7:0] mem_map [bit [31:0]];

  initial begin
    mem_map[32'h1000] = 8'hAA;
    mem_map[32'h2000] = 8'hBB;

    if (mem_map.exists(32'h1000)) begin
      $display("Memory at 0x1000 contains: %h", mem_map[32'h1000]);
    end else begin
      $display("Memory at 0x1000 does not exist.");
    end
  end

endmodule