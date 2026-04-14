# SystemVerilog OOP Basics

Object-Oriented Programming (OOP) is the core paradigm used in UVM testbenches. Understanding classes, objects, inheritance, and polymorphism is essential.

## 1. Classes and Objects

*   **Class:** A blueprint or template. It defines properties (variables) and methods (functions/tasks).
*   **Object:** An instance of a class. Memory is allocated when the object is created using `new()`.
*   **Handle:** A pointer to an object. In SV, you don't manipulate objects directly; you use handles.

```systemverilog
class packet;
  // Properties
  bit [31:0] addr;
  bit [31:0] data;

  // Method
  function void print();
    $display("Addr: %0h, Data: %0h", addr, data);
  endfunction
endclass

// Usage
packet pkt_handle;          // Declare handle (currently null)
pkt_handle = new();         // Create object and assign to handle
pkt_handle.addr = 32'hA;    // Access property
pkt_handle.print();         // Call method
```

## 2. Inheritance

Inheritance allows a new class (derived/child class) to inherit properties and methods from an existing class (base/parent class). This promotes code reuse.

```systemverilog
// Base Class
class base_packet;
  bit [31:0] addr;
endclass

// Derived Class
class error_packet extends base_packet;
  bit error_flag;
endclass
```

### Visualizing Inheritance

```mermaid
classDiagram
    class base_packet {
        +bit [31:0] addr
    }
    class error_packet {
        +bit error_flag
    }
    base_packet <|-- error_packet
```

## 3. Polymorphism

Polymorphism (many forms) allows you to treat derived class objects as if they were base class objects. This is crucial in UVM where a driver might process any generic `uvm_sequence_item`.

*   **Virtual Methods:** To achieve polymorphism, base class methods must be declared as `virtual`. When a virtual method is called via a base class handle, SV looks at the *actual object type* it points to and calls the overridden method in the derived class if it exists.

```systemverilog
class base;
  virtual function void display();
    $display("Base Class");
  endfunction
endclass

class child extends base;
  function void display();
    $display("Child Class");
  endfunction
endclass

module test;
  initial begin
    base b_h;
    child c_h = new();

    b_h = c_h; // Base handle points to child object
    b_h.display(); // Prints "Child Class" because display() is virtual
  end
endmodule
```

### Flowchart: Method Resolution

```mermaid
flowchart TD
    A[Call method via base handle: b_h.display()] --> B{Is method virtual in base?}
    B -- Yes --> C{What object type is b_h pointing to?}
    B -- No --> D[Execute base class method]
    C -- Base --> D
    C -- Child --> E[Execute overridden child class method]
```
