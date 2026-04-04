# Concept 5: SystemVerilog OOP Basics

## Object-Oriented Programming in SV

SystemVerilog introduces OOP to hardware verification, allowing for reusable, scalable, and manageable testbenches. UVM is built entirely on these OOP concepts.

### Key Concepts

1. **Class:** A blueprint for objects. Contains properties (variables) and methods (functions/tasks).
2. **Object:** An instance of a class, dynamically allocated in memory.
3. **Handle:** A pointer to an object. In SV, variables of a class type are handles, not the object itself.
4. **Inheritance:** Creating new classes (derived/child) based on existing classes (base/parent) using the `extends` keyword.
5. **Polymorphism:** The ability of different objects to respond to the same method call in their own specific way, achieved via `virtual` methods.

### OOP Class Hierarchy Example

```mermaid
classDiagram
    class BaseTransaction {
        +int addr
        +int data
        +print() virtual
    }
    class ReadTransaction {
        +int read_id
        +print() virtual
    }
    class WriteTransaction {
        +int write_strobe
        +print() virtual
    }

    BaseTransaction <|-- ReadTransaction : extends
    BaseTransaction <|-- WriteTransaction : extends
```

### Handles and Objects Flow

```mermaid
flowchart TD
    A[Declare Handle: <br> `BaseTransaction tr;`] --> B{Is `tr` null?}
    B -->|Yes| C[Allocate Memory: <br> `tr = new();`]
    C --> D[Object Created in Memory]
    D --> E[Handle `tr` points to Object]
    B -->|No| F[Handle already points to an object]
```

### Virtual Methods

Using `virtual` before a method declaration in a base class ensures that when that method is called via a base class handle pointing to a child class object, the child class's implementation is executed.

```systemverilog
class Base;
  virtual function void display();
    $display("Base Class");
  endfunction
endclass

class Child extends Base;
  function void display();
    $display("Child Class");
  endfunction
endclass

Base b;
Child c = new();
b = c; // Polymorphism: Base handle points to Child object
b.display(); // Prints "Child Class" because display() is virtual
```

## Notes Section:
### Ah-ha moments:
- Handle assignment `a = b` does NOT copy the object. Both handles now point to the same memory location!
