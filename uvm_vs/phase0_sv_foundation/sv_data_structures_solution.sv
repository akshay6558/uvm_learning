// -------------------------------------------------------------------------
// Phase 0 Solution: SystemVerilog Data Structures
// Topic: Queues, Dynamic Arrays, Associative Arrays
// -------------------------------------------------------------------------

module sv_data_structures_solution;

  initial begin
    $display("--- Starting Data Structures Solution ---");

    // ---------------------------------------------------------
    // 1. Queues
    // ---------------------------------------------------------
    $display("\n1. Queues:");
    begin
      // TODO 1: Declare a queue of integers named 'my_queue'
      int my_queue[$];

      // TODO 2: Push the values 10, 20, 30 to the back of the queue
      my_queue.push_back(10);
      my_queue.push_back(20);
      my_queue.push_back(30);

      // TODO 3: Push the value 5 to the front of the queue
      my_queue.push_front(5);

      // TODO 4: Print the current size of the queue
      $display("Queue size: %0d", my_queue.size());

      // TODO 5: Pop the front element and display it
      begin
        int popped_val;
        popped_val = my_queue.pop_front();
        $display("Popped Value: %0d", popped_val);
      end

      // TODO 6: Iterate through the remaining elements using foreach and display them
      foreach(my_queue[i]) begin
        $display("my_queue[%0d] = %0d", i, my_queue[i]);
      end
    end

    // ---------------------------------------------------------
    // 2. Dynamic Arrays
    // ---------------------------------------------------------
    $display("\n2. Dynamic Arrays:");
    begin
      // TODO 7: Declare a dynamic array of bytes named 'payload'
      byte payload[];

      // TODO 8: Allocate memory for 4 elements using new[]
      payload = new[4];

      // TODO 9: Initialize the 4 elements with values 8'hAA, 8'hBB, 8'hCC, 8'hDD
      payload[0] = 8'hAA;
      payload[1] = 8'hBB;
      payload[2] = 8'hCC;
      payload[3] = 8'hDD;

      // TODO 10: Resize the array to 6 elements, preserving the original 4.
      // Set the new elements to 8'hEE, 8'hFF.
      payload = new[6](payload);
      payload[4] = 8'hEE;
      payload[5] = 8'hFF;

      // Print elements
      foreach(payload[i]) $display("payload[%0d] = %h", i, payload[i]);
    end

    // ---------------------------------------------------------
    // 3. Associative Arrays
    // ---------------------------------------------------------
    $display("\n3. Associative Arrays:");
    begin
      // TODO 11: Declare an associative array named 'memory_map'
      // It should store 32-bit data (bit[31:0]) and be indexed by 32-bit addresses (bit[31:0]).
      bit [31:0] memory_map [bit[31:0]];

      // TODO 12: Write data 32'hDEADBEEF to address 32'h1000
      // Write data 32'hCAFEBABE to address 32'h2000
      // Write data 32'h12345678 to address 32'h8000_0000
      memory_map[32'h1000] = 32'hDEADBEEF;
      memory_map[32'h2000] = 32'hCAFEBABE;
      memory_map[32'h8000_0000] = 32'h12345678;

      // TODO 13: Check if data exists at address 32'h1000. If so, display it.
      if (memory_map.exists(32'h1000)) begin
        $display("Data at 0x1000 exists: %h", memory_map[32'h1000]);
      end

      // TODO 14: Check if data exists at address 32'h4000. If it doesn't, display a message.
      if (!memory_map.exists(32'h4000)) begin
        $display("Data at 0x4000 does NOT exist!");
      end

      // Iterate through all entries in the associative array
      $display("Iterating memory map:");
      begin
        int count = 0;
        bit [31:0] key;
        if (memory_map.first(key)) begin
          do begin
            $display("Entry %0d: Addr=%h, Data=%h", count++, key, memory_map[key]);
          end while (memory_map.next(key));
        end
      end
    end

  end
endmodule
