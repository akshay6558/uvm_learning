# SystemVerilog Object-Oriented Programming (OOP)

## Core Concepts
SystemVerilog OOP forms the foundation of modern verification methodologies like UVM. It allows us to model complex transactions and hardware structures elegantly.

### 1. Classes and Objects
A `class` is a blueprint, while an `object` is an instance of that blueprint created using the `new()` constructor.

```mermaid
classDiagram
    class Packet {
      +bit[31:0] addr
      +bit[31:0] data
      +print()
    }
```

### 2. Inheritance
Inheritance allows you to create a new class based on an existing class, absorbing its properties and methods, and adding or overriding them.

```mermaid
classDiagram
    class Packet {
      +bit[31:0] addr
      +bit[31:0] data
      +print()
    }
    class ErrorPacket {
      +bit err_flag
      +print()
    }
    Packet <|-- ErrorPacket : Extends
```

### 3. Polymorphism
Polymorphism allows you to treat a derived class object as a base class object. The `virtual` keyword is crucial here; it tells the simulator to determine which method to call at *runtime* based on the actual object type, rather than the handle type at compile time.

*   **Handle Type:** Determines what variables you can access.
*   **Object Type:** Determines which `virtual` method is executed.

### Practice Files
*   `phase0_sv_foundation/sv_oop.sv`
