# Concept 2: SV OOP & Data Structures

## Object-Oriented Programming (OOP) in SystemVerilog

SystemVerilog extends Verilog by adding OOP capabilities, essential for UVM. Key concepts include **Classes**, **Inheritance**, **Polymorphism**, and **Encapsulation**.

### Class & Object
- **Class:** A blueprint defining properties (variables) and methods (tasks/functions).
- **Object:** An instance of a class.

```systemverilog
class Transaction;
  rand bit [31:0] addr;
  rand bit [31:0] data;

  function new();
    // Constructor logic
  endfunction

  virtual function void display();
    $display("Addr: %0h, Data: %0h", addr, data);
  endfunction
endclass
```

### Inheritance & Polymorphism
- **Inheritance:** Creating a new class from an existing one, inheriting its properties.
- **Polymorphism:** Using a parent class handle to refer to a child class object, allowing dynamic method dispatch.

```mermaid
classDiagram
    class Transaction {
        +bit [31:0] addr
        +bit [31:0] data
        +display()
    }
    class ReadTransaction {
        +bit is_read
        +display()
    }
    class WriteTransaction {
        +bit is_write
        +display()
    }
    Transaction <|-- ReadTransaction
    Transaction <|-- WriteTransaction
```

## Essential Data Structures

### 1. Dynamic Arrays
Size is determined at runtime. Good for storing variable-length data (like bursts).
```systemverilog
int dyn_arr[];
dyn_arr = new[5]; // Allocate 5 elements
```

### 2. Queues
Variable size, allows insertion/deletion anywhere. Excellent for scoreboards and FIFOs.
```systemverilog
int q[$];
q.push_back(10);
int val = q.pop_front();
```

### 3. Associative Arrays
Key-value pairs, ideal for sparse memory modeling.
```systemverilog
int memory[int]; // Key: int, Value: int
memory[32'h1000] = 32'hDEADBEEF;
```

```mermaid
graph TD
    A[Data Structures] --> B(Dynamic Arrays)
    A --> C(Queues)
    A --> D(Associative Arrays)

    B --> E[Variable length bursts]
    C --> F[Scoreboard tracking]
    D --> G[Sparse memory modeling]
```
