// SystemVerilog Data Structures Solutions

module test_data_structures;

  // --- Queues ---
  // SOLUTION 1: Queue declaration
  byte q_bytes[$];

  // --- Dynamic Arrays ---
  // SOLUTION 2: Dynamic array declaration
  int d_arr[];

  // --- Associative Arrays ---
  // SOLUTION 3: Associative array declaration (Sparse memory modeling)
  logic [31:0] mem_map [logic [31:0]];

  initial begin
    byte popped_val;

    // SOLUTION 4: Queue operations
    q_bytes.push_back(8'hAA);
    q_bytes.push_back(8'hBB);
    q_bytes.push_front(8'hCC);

    popped_val = q_bytes.pop_front();
    $display("Popped from queue: %0h (Expected CC)", popped_val);
    $display("Queue size is now: %0d", q_bytes.size());


    // SOLUTION 5: Dynamic Array operations
    d_arr = new[5];
    foreach(d_arr[i]) d_arr[i] = (i+1) * 10;

    $display("Dynamic array size: %0d", d_arr.size());
    $display("d_arr[2] = %0d (Expected 30)", d_arr[2]);


    // SOLUTION 6: Associative Array operations
    mem_map[32'h4000] = 32'hDEADBEEF;
    mem_map[32'h8000] = 32'hCAFEBABE;

    if (mem_map.exists(32'h4000)) begin
      $display("Read from 0x4000: %0h", mem_map[32'h4000]);
    end else begin
      $display("Address 0x4000 not found!");
    end

  end
endmodule
