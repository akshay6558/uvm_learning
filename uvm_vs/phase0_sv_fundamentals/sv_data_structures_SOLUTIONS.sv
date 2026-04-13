// ==============================================================================
// SystemVerilog Data Structures Practice - SOLUTIONS
// ==============================================================================

module test_data_structs;

  // TODO 1: Declare a queue of ints called 'int_q'
  int int_q[$];

  // TODO 2: Declare an associative array of logic [31:0] called 'mem'
  // indexed by logic [15:0] addresses
  logic [31:0] mem[logic [15:0]];

  // TODO 3: Declare a dynamic array of bytes called 'payload'
  byte payload[];

  initial begin
    int pop_val;

    $display("--- Queue Operations ---");
    // Push values 10, 20, 30 to the back of the queue
    int_q.push_back(10);
    int_q.push_back(20);
    int_q.push_back(30);
    // Push value 5 to the front of the queue
    int_q.push_front(5);
    // Pop the front value and print it
    pop_val = int_q.pop_front();
    $display("Popped value: %0d", pop_val);
    $display("Queue contents: %p", int_q);

    $display("--- Associative Array Operations ---");
    // Assign data 32'hAAAA_BBBB to address 16'h1000
    mem[16'h1000] = 32'hAAAA_BBBB;
    // Assign data 32'hCCCC_DDDD to address 16'h2000
    mem[16'h2000] = 32'hCCCC_DDDD;
    // Check if address 16'h1000 exists using the .exists() method and print the result
    if (mem.exists(16'h1000)) begin
      $display("Address 16'h1000 exists with value: %0h", mem[16'h1000]);
    end else begin
      $display("Address 16'h1000 does not exist.");
    end

    $display("--- Dynamic Array Operations ---");
    // Allocate the dynamic array 'payload' to size 4
    payload = new[4];
    // Assign random values to each element
    foreach(payload[i]) begin
      payload[i] = $urandom;
    end
    $display("Payload size 4: %p", payload);
    // Resize the array to size 8 while keeping the old values
    payload = new[8](payload);
    $display("Payload size 8 (after resize): %p", payload);
    // Print the size of the array
    $display("Payload size is: %0d", payload.size());
  end
endmodule
