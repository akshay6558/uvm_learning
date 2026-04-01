# Concept 2: SystemVerilog OOP Basics

## What is OOP in SystemVerilog?

Object-Oriented Programming (OOP) allows you to create reusable, modular testbench components by encapsulating data (properties) and behavior (methods) into **Classes**.

### Key Concepts

#### 1. Classes and Objects
- **Class**: A blueprint or template.
- **Object**: An instance of a class, created dynamically in memory using `new()`.
- **Handle**: A pointer that holds the memory address of an object.

```systemverilog
class Transaction;
  rand bit [31:0] addr;
  rand bit [31:0] data;

  function void print();
    $display("Addr: %0h, Data: %0h", addr, data);
  endfunction
endclass

// Usage
Transaction tr;       // Creates a handle, defaults to null
tr = new();           // Creates an object in memory, handle points to it
```

#### 2. Inheritance
Allows a new class (child/subclass) to inherit properties and methods from an existing class (parent/superclass). Promotes reuse.
Uses the `extends` keyword.

```mermaid
classDiagram
    class Packet {
      +bit [31:0] header
      +bit [31:0] payload
      +print()
    }
    class ErrorPacket {
      +bit error_type
      +print()
    }
    Packet <|-- ErrorPacket : Extends
```

```systemverilog
class ErrorPacket extends Packet;
  bit error_type;

  // Overriding parent method
  function void print();
    super.print(); // Call parent's print
    $display("Error Type: %0b", error_type);
  endfunction
endclass
```

#### 3. Polymorphism
"Many forms". It allows a parent class handle to point to a child class object. When a method is called via the parent handle, it executes the child's implementation **if the method is marked as `virtual`**.

- **Without `virtual`**: The compiler decides which method to call based on the *handle type*.
- **With `virtual`**: The run-time engine decides based on the *object type* the handle points to.

```systemverilog
class Base;
  virtual function void display();
    $display("Base");
  endfunction
endclass

class Child extends Base;
  function void display();
    $display("Child");
  endfunction
endclass

Base b_h;
Child c_h;

initial begin
  c_h = new();
  b_h = c_h;      // Parent handle points to child object
  b_h.display();  // Prints "Child" because display is virtual!
end
```

## Why is this important for UVM?
Everything in UVM is a class!
- `uvm_sequence_item` is a class you extend to make your transactions.
- `uvm_driver` is a class you extend to make your driver.
- The UVM factory relies entirely on polymorphism to substitute objects (e.g., error injection) without changing the base testbench code.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.