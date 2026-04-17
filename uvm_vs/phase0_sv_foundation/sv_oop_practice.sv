module sv_oop_practice;

  // ==========================================
  // PART 1: OOP Basics
  // ==========================================

  class packet;
    rand bit [7:0] addr;
    rand bit [31:0] data;

    // TODO 1: Create a custom print() method that displays addr and data.

    // TODO 2: Create a virtual copy() method to deep copy another packet object into this one.
    // virtual function void copy(packet p);

    // TODO 3: Create a virtual clone() method that returns a new packet object that is a deep copy of 'this'.
    // virtual function packet clone();

  endclass

  class error_packet extends packet;
    rand bit err_flag;

    // TODO 4: Override the print() method to also print err_flag. Use super.print() to print base properties.

  endclass

  // ==========================================
  // PART 2: Data Structures
  // ==========================================

  initial begin
    // --- Queues ---
    // TODO 5: Declare a queue of integers named 'fifo'.

    // TODO 6: Push the values 10, 20, and 30 to the back of the queue.

    // TODO 7: Pop the front value and print it.


    // --- Associative Arrays ---
    // TODO 8: Declare an associative array named 'memory' mapping string keys to integer values.

    // TODO 9: Add entries mapping "ADDR_0" to 100, and "ADDR_1" to 200.

    // TODO 10: Check if "ADDR_0" exists in the array and print its value.

  end

endmodule
