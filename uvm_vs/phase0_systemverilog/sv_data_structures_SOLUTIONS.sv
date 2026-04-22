// sv_data_structures_SOLUTIONS.sv
// Solution File: Data Structures

module test_data_structures;

  initial begin
    // ==========================================
    // Dynamic Arrays
    // ==========================================
    // Solution 1
    byte payload[];

    // Solution 2
    payload = new[5];
    foreach(payload[i]) payload[i] = i + 1; // OR payload = '{1,2,3,4,5};

    // Solution 3
    payload = new[8](payload);


    // ==========================================
    // Queues
    // ==========================================
    // Solution 4
    int scoreboard_q[$];

    // Solution 5
    scoreboard_q.push_back(10);
    scoreboard_q.push_back(20);
    scoreboard_q.push_back(30);

    // Solution 6
    begin
      int val;
      val = scoreboard_q.pop_front();
      $display("Popped value: %0d", val);
    end


    // ==========================================
    // Associative Arrays
    // ==========================================
    // Solution 7
    logic [7:0] sparse_mem[int];

    // Solution 8
    sparse_mem[32'h1000] = 8'hFF;
    sparse_mem[32'h2000] = 8'hAA;

    // Solution 9
    if (sparse_mem.exists(32'h1000)) begin
      $display("Value at 1000: %h", sparse_mem[32'h1000]);
    end

  end

endmodule
