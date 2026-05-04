# Concept: SystemVerilog OOP Basics

## Object-Oriented Programming in SV

SystemVerilog provides extensive OOP capabilities vital for UVM. Key concepts include Classes, Objects, Inheritance, and Polymorphism.

### Visualizing OOP Concepts

```mermaid
classDiagram
    class uvm_object {
      +string name
      +print()
      +copy()
    }
    class axi_transaction {
      +bit [31:0] addr
      +bit [31:0] data
      +bit write_en
      +randomize()
    }
    class axi_burst_transaction {
      +int burst_length
      +print()
    }

    uvm_object <|-- axi_transaction : Inherits
    axi_transaction <|-- axi_burst_transaction : Inherits
```

## Key Terminology

1. **Class**: A blueprint or template. (e.g., `axi_transaction`)
2. **Object**: An instance of a class. Created using `new()`.
3. **Handle**: A pointer to an object.
4. **Inheritance**: Creating a new class from an existing class to extend its functionality (`extends`).
5. **Polymorphism**: The ability to use a base class handle to refer to a derived class object, allowing virtual methods to be overridden.

## Example

```systemverilog
class BasePacket;
  int id;
  virtual function void print();
    $display("BasePacket ID: %0d", id);
  endfunction
endclass

class ExtPacket extends BasePacket;
  int data;
  virtual function void print();
    $display("ExtPacket ID: %0d, Data: %0d", id, data);
  endfunction
endclass
```

## Important Note for UVM
UVM heavily relies on Polymorphism. Overriding default UVM base class methods (like `build_phase`, `run_phase`) and using the UVM factory to substitute components/objects are fundamental patterns.
