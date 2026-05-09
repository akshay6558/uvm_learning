// Practice: SystemVerilog Data Structures

module tb;
  // 1. Queues
  // TODO: Declare a queue of integers named `tx_queue`

  // 2. Associative Arrays
  // TODO: Declare an associative array of strings, indexed by int, named `memory_map`

  initial begin
    // --- Queue Practice ---
    // TODO: Push the values 10, 20, and 30 into the back of `tx_queue`
    // TODO: Pop the front element and print it
    // TODO: Print the current size of the queue

    // --- Associative Array Practice ---
    // TODO: Add an entry to `memory_map` at address 32'h4000 with the string "UART_BASE"
    // TODO: Add an entry to `memory_map` at address 32'h8000 with the string "SPI_BASE"
    // TODO: Check if address 32'h4000 exists in the array and print its value if it does
  end
endmodule
