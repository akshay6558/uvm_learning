// Data Structures Solution

module tb_data_structs;

  // Queues
  string name_q[$];

  // Associative Arrays
  int mem [int];

  // Dynamic Arrays
  byte payload [];

  initial begin
    // --- Queue Practice ---
    name_q.push_back("Alice");
    name_q.push_back("Bob");
    name_q.push_front("Charlie");

    // name_q is now {"Charlie", "Alice", "Bob"}
    $display("Popped from queue: %s", name_q.pop_back()); // Prints "Bob"

    // --- Associative Array Practice ---
    mem[32'h1000] = 42;
    mem[32'h2000] = 99;

    if (mem.exists(32'h1000)) begin
      $display("Data at h1000: %0d", mem[32'h1000]);
    end

    // --- Dynamic Array Practice ---
    payload = new[5];

    foreach(payload[i]) begin
      payload[i] = $urandom();
    end

    // Resize, keeping original data
    payload = new[10](payload);

  end
endmodule