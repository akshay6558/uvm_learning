module sv_data_structs_solution;

  initial begin
    // 1. Queues
    int my_queue[$];
    my_queue.push_back(10);
    my_queue.push_back(20);
    my_queue.push_back(30);

    my_queue.push_front(5);

    int first_val = my_queue.pop_front();

    $display("Queue size: %0d", my_queue.size());
    $display("First value popped: %0d", first_val);

    // 2. Dynamic Arrays
    byte my_dyn_array[];

    // Allocate and initialize
    my_dyn_array = new[4]('{8'hAA, 8'hBB, 8'hCC, 8'hDD});

    // Resize while keeping the old elements
    my_dyn_array = new[6](my_dyn_array);

    // Assign values to new elements
    my_dyn_array[4] = 8'hEE;
    my_dyn_array[5] = 8'hFF;

    // Iterate
    foreach (my_dyn_array[i]) begin
      $display("dyn_array[%0d] = %h", i, my_dyn_array[i]);
    end

    // 3. Associative Arrays
    byte mem[bit [31:0]];

    mem[32'h0000_1000] = 8'hFF;
    mem[32'hFFFF_E000] = 8'hEE;

    // Check existence
    if (!mem.exists(32'h0000_2000)) begin
      $display("No data exists at address 32'h0000_2000.");
    end

    // Iterate over elements using first/next
    bit [31:0] addr;
    if (mem.first(addr)) begin
      do begin
        $display("mem[%h] = %h", addr, mem[addr]);
      end while (mem.next(addr));
    end

  end

endmodule