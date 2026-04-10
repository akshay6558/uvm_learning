// sv_oop.sv
// Practice file for SystemVerilog OOP Concepts

// TODO 1: Create a Base class named 'Packet'
// - Add an integer property 'id'
// - Add a virtual function void 'display()' that prints "Packet ID: [id]"


// TODO 2: Create a Derived class named 'ErrorPacket' that extends 'Packet'
// - Add a bit property 'error_flag'
// - Override the 'display()' function to call the super's display and also print "Error Flag: [error_flag]"


module tb;
  initial begin
    // TODO 3: Declare handles for Packet and ErrorPacket

    // TODO 4: Allocate memory for the ErrorPacket, set id=10, error_flag=1

    // TODO 5: Assign the ErrorPacket handle to the Packet handle (Polymorphism)

    // TODO 6: Call the 'display()' method using the Base class (Packet) handle.
    // Observe which display method gets called.

  end
endmodule
