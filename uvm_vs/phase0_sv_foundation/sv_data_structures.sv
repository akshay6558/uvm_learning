// SystemVerilog Data Structures Practice

module test_data_structures;

  // --- Queues ---
  // TODO 1: Declare a queue of bytes named 'q_bytes'


  // --- Dynamic Arrays ---
  // TODO 2: Declare a dynamic array of integers named 'd_arr'


  // --- Associative Arrays ---
  // TODO 3: Declare an associative array of logic [31:0] indexed by logic [31:0] named 'mem_map'


  initial begin
    // TODO 4: Queue operations
    // - Push the values 8'hAA and 8'hBB to the back of 'q_bytes'
    // - Push 8'hCC to the front
    // - Pop and display the front value


    // TODO 5: Dynamic Array operations
    // - Allocate 'd_arr' with 5 elements
    // - Assign values 10, 20, 30, 40, 50 to the elements
    // - Display the size of the array


    // TODO 6: Associative Array operations
    // - Write 32'hDEADBEEF to address 32'h4000 in 'mem_map'
    // - Write 32'hCAFEBABE to address 32'h8000
    // - Check if address 32'h4000 exists and read it if it does

  end
endmodule
