# Concept 2: SystemVerilog OOP Basics

## What is Object-Oriented Programming in SV?
SystemVerilog adds OOP to Verilog, allowing us to build testbenches using classes, inheritance, and polymorphism. This is the bedrock of UVM.

## Key OOP Concepts

### 1. Classes, Objects, and Handles
- **Class**: A blueprint (like a struct but with methods).
- **Object**: An instance of a class, created using `new()`.
- **Handle**: A pointer to an object.

```mermaid
graph LR
    A[Class Definition] -->|new()| B(Object in Memory)
    C[Handle Variable] -->|Points to| B
```

### 2. Inheritance
A class can derive properties and methods from a base class using the `extends` keyword.

```systemverilog
class packet;
  bit [31:0] addr;
endclass

class axi_packet extends packet;
  bit [3:0] id;
endclass
```

### 3. Polymorphism & Virtual Methods
Polymorphism means "many forms". It allows a base class handle to point to a child class object.
- **Virtual Methods**: Declaring a method as `virtual` tells the simulator to look at the *object type*, not the *handle type*, when deciding which method to execute.

```mermaid
classDiagram
    class BasePacket {
        <<virtual>>
        +print()
    }
    class ReadPacket {
        +print()
    }
    class WritePacket {
        +print()
    }
    BasePacket <|-- ReadPacket
    BasePacket <|-- WritePacket
```

## Example Flow:

```systemverilog
class animal;
  virtual function void make_sound();
    $display("Generic sound");
  endfunction
endclass

class dog extends animal;
  function void make_sound();
    $display("Woof!");
  endfunction
endclass

module test;
  initial begin
    animal a_h; // Base class handle
    dog d_h = new(); // Child class object

    a_h = d_h; // Valid assignment!
    a_h.make_sound(); // Prints "Woof!" because of virtual method
  end
endmodule
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1. Virtual methods are crucial for UVM callbacks and testbench flexibility!
