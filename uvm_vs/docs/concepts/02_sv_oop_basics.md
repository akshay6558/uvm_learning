# SystemVerilog OOP Basics

Object-Oriented Programming (OOP) is a crucial foundation for UVM. It allows us to build complex, reusable, and scalable verification environments.

## 1. Classes, Objects, and Handles

- **Class:** A blueprint or template. It defines properties (variables) and methods (functions/tasks).
- **Object:** An instance of a class occupying space in memory.
- **Handle:** A pointer or reference to an object. By default, handles are `null`.

```systemverilog
class Packet;
  int id;
  int data;

  function void print();
    $display("Packet ID: %0d, Data: %0d", id, data);
  endfunction
endclass

// In a module or program:
Packet pkt;          // Handle created, it is currently null
pkt = new();         // Object created in memory. pkt handle now points to it.
pkt.id = 1;          // Accessing properties via handle
```

## 2. Inheritance

Inheritance allows a new class (derived class) to inherit properties and methods from an existing class (base class).

```mermaid
classDiagram
    class Transaction {
        +int address
        +int data
        +void display()
    }
    class ReadTransaction {
        +int response
        +void display()
    }
    class WriteTransaction {
        +int byte_enable
        +void display()
    }
    Transaction <|-- ReadTransaction
    Transaction <|-- WriteTransaction
```

```systemverilog
class Transaction;
  int addr;
  int data;
endclass

class WriteTransaction extends Transaction;
  int strb; // Additional property
endclass
```

## 3. Polymorphism

Polymorphism ("many forms") allows us to treat objects of different derived classes through a base class handle. The key to polymorphism in SystemVerilog is the `virtual` keyword for methods.

If a base class method is `virtual`, calling it through a base class handle will execute the overridden method in the derived class object that the handle actually points to.

```systemverilog
class Base;
  virtual function void print();
    $display("Base Print");
  endfunction
endclass

class Derived extends Base;
  function void print(); // Overrides Base::print
    $display("Derived Print");
  endfunction
endclass

// Usage:
Base b;
Derived d = new();
b = d; // Base handle points to Derived object
b.print(); // Prints "Derived Print" because print() is virtual!
```

## 4. Encapsulation

Encapsulation hides internal state and requires all interactions to be performed through an object's methods.
- `local`: Accessible only within the same class.
- `protected`: Accessible within the same class and derived classes.
- (default): Publicly accessible.

```systemverilog
class SecurePacket;
  local int secret_key; // Cannot be accessed outside this class

  function void set_key(int key);
    secret_key = key;
  endfunction
endclass
```
