// sv_oop_SOLUTIONS.sv
// Solution file for SystemVerilog OOP Concepts

// TODO 1: Create a Base class named 'Packet'
class Packet;
  int id;

  virtual function void display();
    $display("Packet ID: %0d", id);
  endfunction
endclass

// TODO 2: Create a Derived class named 'ErrorPacket' that extends 'Packet'
class ErrorPacket extends Packet;
  bit error_flag;

  virtual function void display();
    super.display();
    $display("Error Flag: %0b", error_flag);
  endfunction
endclass

module tb;
  initial begin
    // TODO 3: Declare handles for Packet and ErrorPacket
    Packet p_base;
    ErrorPacket p_err;

    // TODO 4: Allocate memory for the ErrorPacket, set id=10, error_flag=1
    p_err = new();
    p_err.id = 10;
    p_err.error_flag = 1;

    // TODO 5: Assign the ErrorPacket handle to the Packet handle (Polymorphism)
    p_base = p_err;

    // TODO 6: Call the 'display()' method using the Base class (Packet) handle.
    // Observe which display method gets called.
    p_base.display(); // Calls ErrorPacket's display due to virtual method

  end
endmodule
