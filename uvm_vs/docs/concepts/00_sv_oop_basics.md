# SystemVerilog OOP Basics

Object-Oriented Programming (OOP) in SystemVerilog allows us to build scalable, reusable, and modular testbenches. UVM is heavily built upon these concepts.

## Core Concepts

1.  **Class:** A blueprint or template. It defines properties (variables/data) and methods (tasks/functions/behavior).
2.  **Object:** An instance of a class created in memory.
3.  **Handle:** A pointer or reference to an object in memory.
4.  **Inheritance:** Creating a new class (derived/child class) based on an existing class (base/parent class), inheriting its properties and methods.
5.  **Polymorphism:** The ability of different objects to respond to the same method call in their own specific way (usually via `virtual` methods).

## Visualizing Class Hierarchy

```mermaid
classDiagram
    class Packet {
        +bit [31:0] address
        +bit [31:0] data
        +print() void
    }
    class ErrorPacket {
        +bit error_flag
        +print() void
    }
    Packet <|-- ErrorPacket : Inherits
```

## Basic Syntax Example

```systemverilog
// 1. Define a Class
class Packet;
  // Properties
  rand bit [7:0] addr;
  rand bit [7:0] data;

  // Methods
  virtual function void print();
    $display("Packet: Addr=%0h, Data=%0h", addr, data);
  endfunction
endclass

// 2. Inheritance
class ErrorPacket extends Packet;
  bit inject_error;

  // Polymorphism: Overriding the parent's method
  virtual function void print();
    super.print(); // Call parent method
    $display("Error Flag: %0b", inject_error);
  endfunction
endclass

// 3. Usage inside a module or program
module test;
  initial begin
    Packet pkt;        // Declare handle
    ErrorPacket epkt;  // Declare handle

    pkt = new();       // Create object
    epkt = new();      // Create object

    pkt.print();       // Calls Packet::print
    epkt.print();      // Calls ErrorPacket::print
  end
endmodule
```

## Why `virtual` methods?
Without the `virtual` keyword, SystemVerilog determines which method to call based on the **type of the handle**, not the actual object it points to. `virtual` tells SV to look at the **actual object** in memory and call its specific method. This is essential for UVM phases and callbacks.
