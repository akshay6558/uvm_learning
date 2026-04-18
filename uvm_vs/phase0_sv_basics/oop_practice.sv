// Practice: SystemVerilog OOP Basics

class BasePacket;
  bit [31:0] addr;
  bit [31:0] data;

  // TODO 1: Add a virtual function named 'print' that displays addr and data.

endclass

// TODO 2: Create a class named 'ErrorPacket' that extends 'BasePacket'.
// Add a new property: bit error_flag.
// Override the 'print' function to display addr, data, AND error_flag.


module test_oop;
  initial begin
    // TODO 3: Declare a handle for BasePacket and a handle for ErrorPacket.

    // TODO 4: Instantiate the ErrorPacket, set addr to 32'hAA, data to 32'hBB, error_flag to 1.

    // TODO 5: Assign the ErrorPacket handle to the BasePacket handle.

    // TODO 6: Call the 'print()' function using the BasePacket handle.
    // If you used 'virtual' correctly, it should print the ErrorPacket's version!
  end
endmodule
