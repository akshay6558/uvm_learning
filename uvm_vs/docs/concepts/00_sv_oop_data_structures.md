# SystemVerilog Object-Oriented Programming (OOP) & Data Structures

## 1. Object-Oriented Programming Basics

SystemVerilog extends Verilog by adding full Object-Oriented Programming (OOP) capabilities. OOP allows us to create modular, reusable, and abstract verification environments.

### 1.1 Classes and Objects
*   **Class:** A blueprint defining properties (variables) and methods (functions/tasks).
*   **Object:** An instance of a class allocated in memory.
*   **Handle:** A pointer to an object. In SV, variables of a class type are handles, not the objects themselves.

```systemverilog
class Transaction;
  rand bit [31:0] addr;
  rand bit [31:0] data;

  function void print();
    $display("Addr: %0h, Data: %0h", addr, data);
  endfunction
endclass

// Usage
Transaction tr;       // 'tr' is a handle, initially null
tr = new();           // Creates an object and assigns its memory address to 'tr'
```

### 1.2 Inheritance and Polymorphism
*   **Inheritance:** Creating a new class (derived) from an existing class (base).
*   **Polymorphism:** The ability to use a base class handle to call a method that was overridden in a derived class (requires `virtual` methods).

```systemverilog
class BasePacket;
  virtual function void display();
    $display("Base Packet");
  endfunction
endclass

class ErrorPacket extends BasePacket;
  function void display(); // Overrides base class method
    $display("Error Packet");
  endfunction
endclass
```

## 2. Copying Objects: Shallow vs. Deep Copy

When you assign one handle to another (`tr2 = tr1;`), both handles point to the *same* object. To duplicate the object itself, you need a copy mechanism.

### 2.1 Shallow Copy (`new`)
Copies all properties at the first level. If a property is an object handle, it copies the handle (so both objects now share the nested object).

```systemverilog
tr2 = new tr1; // Shallow copy
```

### 2.2 Deep Copy (Custom `copy()` method)
Copies all properties, and recursively creates new copies of any nested objects.

```systemverilog
class NestedClass;
    int x;
endclass

class MainClass;
    int y;
    NestedClass n_obj;

    function void copy(MainClass rhs);
        this.y = rhs.y;
        this.n_obj = new(); // Create new nested object
        this.n_obj.x = rhs.n_obj.x;
    endfunction
endclass
```

### Memory Map Visualization (Deep vs Shallow)

```mermaid
graph TD
    subgraph "Handle Assignment (tr2 = tr1)"
        H1(tr1) --> O1[Object 1 Memory]
        H2(tr2) --> O1
    end

    subgraph "Shallow Copy (tr2 = new tr1)"
        H3(tr1) --> O2[Object 1 Memory <br/> Nested Handle: h1]
        O2 -.-> NestedO1[Nested Object Memory]
        H4(tr2) --> O3[Object 2 Memory <br/> Nested Handle: h1]
        O3 -.-> NestedO1
    end

    subgraph "Deep Copy (Custom copy())"
        H5(tr1) --> O4[Object 1 Memory <br/> Nested Handle: h1]
        O4 -.-> NestedO2[Nested Object 1 Memory]
        H6(tr2) --> O5[Object 2 Memory <br/> Nested Handle: h2]
        O5 -.-> NestedO3[Nested Object 2 Memory]
    end
```

## 3. SystemVerilog Data Structures

### 3.1 Dynamic Arrays
Sized at runtime. Good for storing contiguous blocks of data (e.g., payloads).
```systemverilog
int dyn_arr[];
dyn_arr = new[10]; // Allocate 10 elements
```

### 3.2 Queues
Dynamically resizing array with built-in methods for push/pop at both ends. Ideal for FIFOs and scoreboards.
```systemverilog
int my_queue[$];
my_queue.push_back(5);
my_queue.push_front(10);
int val = my_queue.pop_back();
```

### 3.3 Associative Arrays
Key-value stores (like dictionaries in Python or HashMaps in Java). Sparse memory allocation. Excellent for modeling large memories where only a few addresses are used.
```systemverilog
int mem[int]; // Associative array with int key and int value
mem[32'hFFFF_0000] = 55; // Only allocates memory for this specific entry
```
