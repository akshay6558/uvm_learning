// -------------------------------------------------------------------------
// Phase 0: SystemVerilog Data Structures Solutions
// -------------------------------------------------------------------------

module sv_data_struct_practice_SOLUTIONS;

  initial begin
    // -----------------------------------------------------------------------
    // TODO 1: Queues
    // -----------------------------------------------------------------------
    int tx_queue[$];
    int pop_val;

    tx_queue.push_back(10);
    tx_queue.push_back(20);
    tx_queue.push_back(30);

    pop_val = tx_queue.pop_front();
    $display("Popped value: %0d", pop_val); // Should be 10
    $display("Queue size: %0d", tx_queue.size()); // Should be 2

    // -----------------------------------------------------------------------
    // TODO 2: Associative Arrays (Sparse Memory)
    // -----------------------------------------------------------------------
    int mem[int];

    mem[32'h1000] = 32'hAA;
    mem[32'h2000] = 32'hBB;

    if (mem.exists(32'h1500)) begin
      $display("Value at 1500: %0h", mem[32'h1500]);
    end else begin
      $display("Address uninitialized");
    end

  end

endmodule
