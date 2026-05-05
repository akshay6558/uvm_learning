# Concept 2: SystemVerilog OOP Basics

## Object-Oriented Programming (OOP) in SystemVerilog

OOP in SystemVerilog allows for modeling complex testbenches by encapsulating data (properties) and behavior (methods) into classes.

### Core OOP Pillars

```mermaid
flowchart TD
    OOP[OOP in SystemVerilog]
    OOP --> Encapsulation
    OOP --> Inheritance
    OOP --> Polymorphism

    Encapsulation --> DataHiding[Hiding internal state\nlocal/protected]
    Inheritance --> Reusability[Extending base classes\nusing 'extends']
    Polymorphism --> Overriding[Dynamic method dispatch\nusing 'virtual' methods]
```

### 1. Classes and Objects
- **Class**: A blueprint defining properties (variables) and methods (tasks/functions).
- **Object**: An instance of a class, created using the `new()` constructor.

```systemverilog
class Transaction;
  bit [31:0] addr;
  bit [31:0] data;

  function new(bit [31:0] a = 0, bit [31:0] d = 0);
    this.addr = a;
    this.data = d;
  endfunction
endclass

// Usage
Transaction t1 = new(32'h100, 32'hFF);
```

### 2. Inheritance
Allows a new class (derived class) to inherit properties and methods from an existing class (base class) using the `extends` keyword.

```systemverilog
class AXI_Transaction extends Transaction;
  bit write_en;

  function new(bit [31:0] a, bit [31:0] d, bit we);
    super.new(a, d); // Call base class constructor
    this.write_en = we;
  endfunction
endclass
```

### 3. Polymorphism
Polymorphism ("many forms") allows methods to do different things based on the object calling them. This is achieved using `virtual` methods.

When a method in a base class is declared `virtual`, SystemVerilog dynamically binds the method call at runtime to the appropriate implementation in the derived class.

```systemverilog
class BasePacket;
  virtual function void print();
    $display("Base Packet");
  endfunction
endclass

class ExtendedPacket extends BasePacket;
  function void print();
    $display("Extended Packet");
  endfunction
endclass
```

### 4. Encapsulation
Protecting data from unintended modification by restricting access.
- `local`: Only accessible within the same class.
- `protected`: Accessible within the same class and derived classes.
- `public` (default): Accessible from anywhere.
