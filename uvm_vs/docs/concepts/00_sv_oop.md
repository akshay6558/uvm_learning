# Concept 0: SystemVerilog OOP

Object-Oriented Programming is the foundation of UVM. In Verilog, we mostly used modules (static hierarchy). In SystemVerilog, we use classes (dynamic hierarchy).

## Classes and Objects
- A `class` defines a new data type containing properties (variables) and methods (functions/tasks).
- An object is an instance of a class, allocated dynamically using the `new()` constructor.
- By default, variables in SV classes are uninitialized (null handles for objects, `0` for scalars).

## Inheritance
Inheritance allows one class to inherit the properties and methods of another. UVM is built on a massive inheritance tree (e.g., `uvm_sequence_item` extends `uvm_transaction` extends `uvm_object`).

```systemverilog
class base;
  int a;
endclass

class extended extends base;
  int b;
endclass
```

## Polymorphism and Virtual Methods
Polymorphism means "many forms". It allows a base class handle to hold an object of a derived class.
When you call a method using that base class handle, which method executes?
- If the method is **not** virtual, the *base class* method executes (based on the handle type).
- If the method is **virtual**, the *derived class* method executes (based on the actual object type).

In UVM, almost all important phase methods and reporting methods are `virtual` so you can override them!

## Diagram

```mermaid
classDiagram
    class uvm_object {
        +print() virtual
        +copy() virtual
        +clone() virtual
    }
    class uvm_transaction {
        +accept_tr()
    }
    class uvm_sequence_item {
        +set_sequence()
    }
    class my_axi_item {
        +addr : bit[31:0]
        +data : bit[31:0]
    }
    uvm_object <|-- uvm_transaction
    uvm_transaction <|-- uvm_sequence_item
    uvm_sequence_item <|-- my_axi_item
```
