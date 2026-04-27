// Phase 0: SystemVerilog OOP Practice
// Topic: Classes, Inheritance, Copy, and Clone

// Task 1: Create a Base Class
class Packet;
  rand bit [7:0] addr;
  rand bit [31:0] data;

  // TODO: Add a constructor `new` to initialize addr and data to 0 by default.

  // TODO: Create a virtual function `display` to print the addr and data.

  // TODO: Create a virtual function `copy` that takes a Packet object and copies its fields to this object.
  // Note: Handle deep copy if there were nested objects, though we only have scalars here.

  // TODO: Create a virtual function `clone` that returns a new Packet object with the same state.
endclass

// Task 2: Create a Derived Class
// TODO: Extend the `Packet` class to create an `ExtendedPacket` class.
// Add a new random property `bit [3:0] id;`
class ExtendedPacket extends Packet;

  // TODO: Override the `new` constructor.

  // TODO: Override the `display` function to include the `id`.

  // TODO: Override the `copy` function. Make sure to call `super.copy(...)`.

  // TODO: Override the `clone` function. Make sure to cast properly.

endclass
