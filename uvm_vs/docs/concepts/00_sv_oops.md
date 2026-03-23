# Concept 0: SystemVerilog Object-Oriented Programming (OOP)

## Why OOP for Verification?

SystemVerilog introduced Object-Oriented Programming to build dynamic and reusable testbenches. Before OOP, verification relied on static elements (modules, always blocks). With OOP, testbenches use **dynamic elements** (classes, objects) that can be created on the fly.

### Key Concepts

#### 1. Class vs. Object
- **Class:** A blueprint or template. (e.g., `class axi_transaction;`)
- **Object:** An instance of a class, existing in memory. (e.g., `axi_transaction tx = new();`)

#### 2. Encapsulation
- Hiding internal states and requiring all interactions to be performed through an object's methods.
- In SV, we use `local` or `protected` keywords.
  - `local`: Accessible only within the defining class.
  - `protected`: Accessible within the defining class and derived classes.

#### 3. Inheritance
- Creating a new class (derived/child class) from an existing class (base/parent class).
- Allows for code reuse and logical hierarchy.

```mermaid
classDiagram
    class uvm_object {
        +string name
        +print()
        +copy()
    }
    class uvm_transaction {
        +time begin_time
        +time end_time
    }
    class axi_sequence_item {
        +rand bit [31:0] addr
        +rand bit [31:0] data
        +constraint addr_c
    }

    uvm_object <|-- uvm_transaction
    uvm_transaction <|-- axi_sequence_item
```

#### 4. Polymorphism
- "Many forms" - the ability to call a method on a base class handle, but have the specific implementation of a derived class execute.
- Achieved using `virtual` methods.

```systemverilog
class Base;
  virtual function void print();
    $display("Base Class");
  endfunction
endclass

class Derived extends Base;
  function void print();
    $display("Derived Class");
  endfunction
endclass

// Polymorphism in action:
Base b_handle;
Derived d_obj = new();

b_handle = d_obj;  // Base handle points to Derived object
b_handle.print();  // Output: "Derived Class" (because print() is virtual)
```

## Static Methods and Variables

- `static` variables: Shared among all instances of a class. There is only one copy in memory.
- `static` methods: Can be called without creating an object of the class (e.g., `my_class::my_static_method()`). They can only access static variables.

## Notes Section (Fill as you learn):

### Questions I had:
1. When should a method be virtual?
   - Answer: Whenever you expect a child class might need to override/re-implement its behavior. In UVM, most standard callbacks/functions (`build_phase`, `run_phase`, `copy`, `print`) are virtual.

### Ah-ha moments:
1.

### Things to remember:
1.
