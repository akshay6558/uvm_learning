// Phase 0: SystemVerilog OOP Practice SOLUTIONS
// Topic: Classes, Inheritance, Copy, and Clone

// Task 1: Create a Base Class
class Packet;
  rand bit [7:0] addr;
  rand bit [31:0] data;

  // TODO: Add a constructor `new` to initialize addr and data to 0 by default.
  function new();
    addr = 0;
    data = 0;
  endfunction

  // TODO: Create a virtual function `display` to print the addr and data.
  virtual function void display();
    $display("Packet: addr=%0h, data=%0h", addr, data);
  endfunction

  // TODO: Create a virtual function `copy` that takes a Packet object and copies its fields to this object.
  // Note: Handle deep copy if there were nested objects, though we only have scalars here.
  virtual function void copy(Packet rhs);
    if (rhs == null) begin
      $error("Attempting to copy a null object");
      return;
    end
    this.addr = rhs.addr;
    this.data = rhs.data;
  endfunction

  // TODO: Create a virtual function `clone` that returns a new Packet object with the same state.
  virtual function Packet clone();
    Packet p = new();
    p.copy(this);
    return p;
  endfunction
endclass

// Task 2: Create a Derived Class
// TODO: Extend the `Packet` class to create an `ExtendedPacket` class.
// Add a new random property `bit [3:0] id;`
class ExtendedPacket extends Packet;
  rand bit [3:0] id;

  // TODO: Override the `new` constructor.
  function new();
    super.new();
    id = 0;
  endfunction

  // TODO: Override the `display` function to include the `id`.
  virtual function void display();
    super.display();
    $display("ExtendedPacket: id=%0h", id);
  endfunction

  // TODO: Override the `copy` function. Make sure to call `super.copy(...)`.
  virtual function void copy(Packet rhs);
    ExtendedPacket ext_rhs;
    if (!$cast(ext_rhs, rhs)) begin
       $error("Cast failed in copy method");
       return;
    end
    super.copy(rhs); // Copy base properties
    this.id = ext_rhs.id;
  endfunction

  // TODO: Override the `clone` function. Make sure to cast properly.
  virtual function Packet clone();
    ExtendedPacket p = new();
    p.copy(this);
    return p;
  endfunction
endclass
