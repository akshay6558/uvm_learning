# Concept: SystemVerilog OOP Basics

## Classes and Objects
SystemVerilog supports Object-Oriented Programming (OOP) to help encapsulate data and behavior.

### Visual Flow of Instantiation vs Creation
```mermaid
graph TD
    A[Declare Handle] -->|packet p;| B(Handle is null)
    B --> C[Create Object]
    C -->|p = new();| D(Handle points to Memory)
```

## Polymorphism
Polymorphism allows a base class handle to point to a derived class object. This is heavily used in UVM (e.g., `uvm_component c = uvm_agent_inst;`).

```mermaid
classDiagram
    base_packet <|-- extended_packet
    class base_packet{
      +int addr
      +display()
    }
    class extended_packet{
      +int id
      +display()
    }
```
*Note: To use polymorphism for methods, the method in the base class MUST be declared as `virtual`.*
