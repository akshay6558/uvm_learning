# SystemVerilog OOP Basics

This document covers the fundamental Object-Oriented Programming (OOP) concepts in SystemVerilog, essential for building UVM testbenches.

## 1. Classes and Objects

A **class** is a blueprint defining data (properties) and behavior (methods). An **object** is a specific instance of a class in memory.

```mermaid
classDiagram
    class Packet {
        +bit[31:0] addr
        +bit[31:0] data
        +bit write_en
        +new()
        +display()
        +copy(Packet rhs)
    }
```

### Instantiation

```systemverilog
Packet pkt1;        // Creates a handle (pointer), initially null
pkt1 = new();       // Allocates memory and calls the constructor
```

## 2. Inheritance

Inheritance allows a new class (derived class) to inherit properties and methods from an existing class (base class), promoting code reuse.

```mermaid
classDiagram
    class BaseTransaction {
        +int id
        +new()
    }
    class AXI_Transaction {
        +bit[31:0] addr
        +bit[2:0] prot
        +new()
    }
    BaseTransaction <|-- AXI_Transaction
```

```systemverilog
class AXI_Transaction extends BaseTransaction;
    // inherits 'id' from BaseTransaction
endclass
```

## 3. Polymorphism

Polymorphism ("many forms") allows a base class handle to point to a derived class object. When a `virtual` method is called via the base handle, the derived class's implementation is executed. This is the cornerstone of UVM's factory and callback mechanisms.

```systemverilog
class Base;
    virtual function void print();
        $display("Base");
    endfunction
endclass

class Derived extends Base;
    function void print();
        $display("Derived");
    endfunction
endclass

// Usage:
Base b_handle;
Derived d_obj = new();
b_handle = d_obj; // Valid assignment
b_handle.print(); // Prints "Derived" because print() is virtual
```

## 4. Shallow Copy vs. Deep Copy

Understanding copying is critical in verification to avoid unintended side effects when modifying transactions.

### Memory Map Visualization

```mermaid
flowchart TD
    subgraph Shallow Copy
        H1[Handle A] --> Obj1{Object 1\n data=10\n *ptr}
        H2[Handle B] --> Obj2{Object 2\n data=10\n *ptr}
        Obj1 -.-> InnerObj{Shared Inner Object}
        Obj2 -.-> InnerObj
    end

    subgraph Deep Copy
        H3[Handle C] --> Obj3{Object 3\n data=10\n *ptr}
        H4[Handle D] --> Obj4{Object 4\n data=10\n *ptr}
        Obj3 -.-> InnerObjA{Inner Object A}
        Obj4 -.-> InnerObjB{Inner Object B}
    end
```

### Shallow Copy

Creates a new object and copies all properties. However, if a property is a handle to another object, only the *handle* is copied, meaning both the original and the copy point to the *same* inner object.

```systemverilog
Packet p1 = new();
Packet p2 = new p1; // Shallow copy syntax
```

### Deep Copy (The `copy()` method)

Creates a new object and recursively creates new copies of any inner objects. This ensures complete independence. You must implement this manually, usually via a `copy()` method.

```systemverilog
class Packet;
    Header hdr;
    int data;

    function void copy(Packet rhs);
        this.data = rhs.data;
        this.hdr = new();       // Create new inner object
        this.hdr.copy(rhs.hdr); // Deep copy inner object
    endfunction
endclass
```

### The `clone()` Method

A common pattern in UVM is `clone()`, which combines creation and deep copying:

```systemverilog
virtual function Packet clone();
    Packet c = new();
    c.copy(this);
    return c;
endfunction
```
