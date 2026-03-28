# Concept 2: SystemVerilog OOP Basics

## What is Object-Oriented Programming (OOP)?

OOP is a programming paradigm based on the concept of "objects," which can contain data (properties) and code (methods). In SystemVerilog, OOP is essential for building flexible, reusable, and structured testbenches, particularly in UVM.

## Key OOP Concepts in SystemVerilog

### 1. Classes and Objects

*   **Class:** A blueprint or template for creating objects. It defines the properties (variables) and methods (functions/tasks) that the objects will have.
*   **Object:** An instance of a class. When you `create` or `new()` a class, you instantiate an object in memory.
*   **Handle:** A pointer to an object. When you declare a class variable, you are declaring a handle, not the object itself. You must allocate memory using `new()` to create the object.

```systemverilog
// Class Definition
class packet;
  // Properties (data)
  bit [31:0] addr;
  bit [31:0] data;

  // Method (behavior)
  function void print();
    $display("Packet: addr=%0h, data=%0h", addr, data);
  endfunction
endclass

// Instantiation
packet pkt_handle;         // Declare a handle (currently null)
pkt_handle = new();        // Create the object, handle now points to it
pkt_handle.addr = 32'hA;   // Access properties
pkt_handle.print();        // Call methods
```

### 2. Inheritance

Inheritance allows a new class (subclass/child class) to inherit the properties and methods of an existing class (superclass/parent class). This promotes code reuse and logical hierarchy.

```mermaid
classDiagram
    class packet {
        +bit [31:0] addr
        +bit [31:0] data
        +print()
    }
    class error_packet {
        +bit error_flag
        +print()
    }
    packet <|-- error_packet
```

```systemverilog
class error_packet extends packet;
  bit error_flag;

  // Overriding the print method from the parent class
  function void print();
    super.print(); // Call parent's print method
    $display("Error Flag: %0b", error_flag);
  endfunction
endclass
```

### 3. Polymorphism

Polymorphism means "many forms." In SystemVerilog, it allows a parent class handle to point to a child class object. When a **virtual** method is called via that handle, the system dynamically determines which version of the method to execute based on the actual object type, not the handle type.

*   Methods must be declared as `virtual` in the base class for polymorphism to work.

```systemverilog
class base_packet;
  virtual function void send();
    $display("Sending Base Packet");
  endfunction
endclass

class eth_packet extends base_packet;
  virtual function void send();
    $display("Sending Ethernet Packet");
  endfunction
endclass

base_packet bp_handle;
eth_packet ep_obj;

initial begin
  ep_obj = new();
  bp_handle = ep_obj; // Parent handle points to child object

  // Due to virtual keyword, this calls eth_packet's send()
  bp_handle.send();
end
```

### 4. Encapsulation

Encapsulation hides the internal state of an object and requires all interaction to be performed through an object's methods. This protects data integrity.

*   `local`: Accessible only within the class where it's defined.
*   `protected`: Accessible within the class and its subclasses.
*   `public` (default): Accessible from anywhere.

```systemverilog
class secure_data;
  local bit [31:0] secret_key; // Cannot be accessed directly from outside

  function void set_key(bit [31:0] key);
    secret_key = key;
  endfunction
endclass
```

## Summary Checklist

- [ ] Understand the difference between a class, an object, and a handle.
- [ ] Know how to use `extends` for inheritance.
- [ ] Understand the role of `virtual` methods in enabling polymorphism.
- [ ] Know when to use `local` or `protected` for encapsulation.
