// SOLUTIONS: SystemVerilog Data Structures

module tb;
  // 1. Queues
  int tx_queue[$];

  // 2. Associative Arrays
  string memory_map[int];

  initial begin
    int val;
    // --- Queue Practice ---
    tx_queue.push_back(10);
    tx_queue.push_back(20);
    tx_queue.push_back(30);

    val = tx_queue.pop_front();
    $display("Popped value: %0d", val);
    $display("Queue size: %0d", tx_queue.size());

    // --- Associative Array Practice ---
    memory_map[32'h4000] = "UART_BASE";
    memory_map[32'h8000] = "SPI_BASE";

    if (memory_map.exists(32'h4000)) begin
      $display("Address 0x4000 contains: %s", memory_map[32'h4000]);
    end
  end
endmodule
