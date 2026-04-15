// Solution File: SV Data Structures

module tb_data_structures_SOLUTIONS;

  initial begin
    // ---------------------------------------------------------
    // TODO 1: Queues
    // ---------------------------------------------------------
    int tx_queue[$];
    int popped_val;

    tx_queue.push_back(10);
    tx_queue.push_back(20);
    tx_queue.push_back(30);

    popped_val = tx_queue.pop_front();
    $display("Popped Value: %0d", popped_val);
    $display("Queue Size: %0d", tx_queue.size());

    // ---------------------------------------------------------
    // TODO 2: Dynamic Arrays
    // ---------------------------------------------------------
    byte payload[];

    payload = new[4]; // Allocate
    payload[0] = 8'hAA;
    payload[1] = 8'hBB;
    payload[2] = 8'hCC;
    payload[3] = 8'hDD;

    payload = new[8](payload); // Resize while keeping data
    $display("Payload size after resize: %0d", payload.size());

    // ---------------------------------------------------------
    // TODO 3: Associative Arrays (Sparse Memory Modeling)
    // ---------------------------------------------------------
    logic [31:0] memory [logic [31:0]];

    memory[32'h1000] = 32'hDEADBEEF;
    memory[32'h2000] = 32'hCAFEBABE;

    if (memory.exists(32'h1000)) begin
      $display("Address 'h1000 exists! Data: 'h%0h", memory[32'h1000]);
    end else begin
      $display("Address 'h1000 does not exist.");
    end
  end

endmodule
