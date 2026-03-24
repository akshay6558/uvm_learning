// Phase 0: SystemVerilog Data Structures Solution

module ds_test;
  initial begin
    // --- QUEUE PRACTICE ---
    int q[$];
    int popped_val;

    q.push_back(10);
    q.push_back(20);
    q.push_back(30);

    popped_val = q.pop_front();
    $display("Queue: Popped = %0d, Remaining Size = %0d", popped_val, q.size());

    // --- DYNAMIC ARRAY PRACTICE ---
    bit [7:0] payload[];

    payload = new[5];

    payload[0] = 8'hAA;
    payload[4] = 8'hBB;
    $display("Dynamic Array: Size = %0d, [0] = %0h, [4] = %0h", payload.size(), payload[0], payload[4]);

    // --- ASSOCIATIVE ARRAY PRACTICE ---
    int scoreboard[string];

    scoreboard["TX_COUNT"] = 100;
    scoreboard["RX_COUNT"] = 98;

    if (!scoreboard.exists("ERROR_COUNT")) begin
      $display("Associative Array: Key 'ERROR_COUNT' does not exist.");
    end else begin
      $display("Associative Array: 'ERROR_COUNT' = %0d", scoreboard["ERROR_COUNT"]);
    end

    $display("DS Test Completed");
  end
endmodule
