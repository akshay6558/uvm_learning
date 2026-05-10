module sv_oops_practice;

  // ==========================================
  // EXERCISE 1: Classes and Inheritance
  // ==========================================
  class Packet;
    rand bit [7:0] data;

    // TODO 1: Create a virtual print method that displays "Packet Data: [data]"

  endclass

  class ErrorPacket extends Packet;
    bit [3:0] error_code;

    // TODO 2: Override the print method to display both packet data AND error_code.
    // Remember to call the parent class's print method!

  endclass


  // ==========================================
  // EXERCISE 2: Copying (Deep Copy)
  // ==========================================
  class Payload;
    int id;
  endclass

  class Container;
    int size;
    Payload p;

    function new();
      p = new();
    endfunction

    // TODO 3: Implement a true deep copy method.
    // function void copy(Container rhs);
    // ...
    // endfunction
  endclass


  // ==========================================
  // EXERCISE 3: Data Structures (Queues & Associative Arrays)
  // ==========================================
  initial begin
    // --- Queues ---
    // TODO 4: Declare an integer queue named 'scoreboard'.

    // TODO 5: Push the values 10, 20, and 30 to the BACK of the queue.

    // TODO 6: Pop the front value off the queue and print it.


    // --- Associative Arrays ---
    // TODO 7: Declare an associative array of ints, indexed by a string (name it 'memory_map').

    // TODO 8: Assign the value 32'hFF to the key "STATUS_REG".

    // TODO 9: Check if "STATUS_REG" exists in the array and print a success message if it does.

  end

endmodule
