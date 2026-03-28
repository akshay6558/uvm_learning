// sv_data_structures.sv

module sv_data_structures;

  // ==========================================
  // TODO 1: Dynamic Arrays
  // - Declare a dynamic array of integers named 'dyn_arr'
  // - In an initial block, allocate 5 elements to it
  // - Initialize it with values 10, 20, 30, 40, 50
  // - Resize it to 10 elements while retaining the first 5
  // - Display the size of the array
  // ==========================================

  // int dyn_arr[];

  // initial begin
  //   // your code here
  // end

  // ==========================================
  // TODO 2: Queues
  // - Declare a queue of strings named 'tx_queue'
  // - Push the strings "packet_1", "packet_2", and "packet_3" to the back of the queue
  // - Push "packet_0" to the front of the queue
  // - Pop the front element and store it in a string variable 'current_tx'
  // - Print the value of 'current_tx' and the remaining contents of 'tx_queue'
  // ==========================================

  // string tx_queue[$];
  // string current_tx;

  // initial begin
  //   // your code here
  // end

  // ==========================================
  // TODO 3: Associative Arrays
  // - Declare an associative array named 'mem_map'
  // - The keys should be 32-bit addresses, and values should be 8-bit data
  // - Write 8'hAA to address 32'h1000
  // - Write 8'hBB to address 32'h2000
  // - Check if address 32'h1000 exists using the .exists() method
  //   - If it does, print the value stored there
  // ==========================================

  // bit [7:0] mem_map [bit [31:0]];

  // initial begin
  //   // your code here
  // end

endmodule
