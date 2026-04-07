# Phase 0: SystemVerilog Foundation Concepts

Before diving into UVM, a solid understanding of SystemVerilog's verification features is critical. UVM is entirely built upon these constructs.

## 1. Object-Oriented Programming (OOP) in SV

SystemVerilog introduced class-based OOP to hardware verification, allowing for dynamic memory allocation and scalable testbenches.

### Key Concepts

*   **Classes and Objects**: A `class` is a blueprint. An object is a dynamic instance of a class, created using the `new()` function.
*   **Inheritance**: Using the `extends` keyword, a derived class inherits properties and methods from a base class. This is central to UVM's expandability (e.g., extending `uvm_sequence_item`).
*   **Polymorphism & Virtual Methods**: By declaring a method as `virtual`, SystemVerilog resolves the method call at runtime based on the object's actual type, not the handle's type. This allows base class handles to correctly call overridden methods in derived classes.

```mermaid
classDiagram
    class transaction {
        +bit [31:0] addr
        +bit [31:0] data
        +bit write_en
        +new()
        +virtual void copy()
        +virtual transaction clone()
        +virtual void print()
    }
    class error_transaction {
        +bit error_inject
        +virtual void copy()
        +virtual transaction clone()
        +virtual void print()
    }
    transaction <|-- error_transaction
```

## 2. Copy vs. Clone

When duplicating objects, especially random transactions, understanding how memory is copied is essential to avoid corrupting data across different parts of the testbench.

*   **Shallow Copy**: `tr2 = new tr1;`
    *   Copies the top-level properties of the object.
    *   **Danger**: If `tr1` contains a handle to *another* object, `tr2` gets the same handle. Modifying the inner object via `tr2` will also change it for `tr1`.

*   **Deep Copy**: Custom `copy()` method.
    *   You explicitly write a function to copy all fields.
    *   If the class has object handles, the `copy()` method must instantiate new sub-objects and copy their contents recursively.

*   **Clone**: Custom `clone()` method.
    *   Creates a brand new object AND performs a deep copy in one step.
    *   Standard practice in UVM (though UVM macros handle much of the boilerplate).

```mermaid
flowchart LR
    subgraph Shallow Copy
        H1(Handle 1) --> ObjA(Object A)
        H2(Handle 2) --> ObjA
    end

    subgraph Deep Copy / Clone
        H3(Handle 3) --> ObjB(Object B)
        H4(Handle 4) --> ObjC(Object C)
        ObjB -. "Values Copied" .-> ObjC
    end
```

## 3. Data Structures

SystemVerilog provides several advanced data structures for verification:

*   **Queues** (`int q[$];`): Ideal for scoreboards and modeling FIFOs. Elements can be added/removed from the front or back (`push_back`, `pop_front`). They resize automatically.
*   **Dynamic Arrays** (`int da[];`): Useful when the array size is determined at runtime (e.g., payload size). Must be allocated using `new[size]`.
*   **Associative Arrays** (`int mem[longint];`): Sparse arrays. Perfect for modeling large memory spaces or associative lookup tables (like a hash map) where allocating contiguous memory would be inefficient.

## 4. Assertions (SVA)

SystemVerilog Assertions are declarative rules used to verify design intent and protocol rules.

*   **Immediate Assertions**: Evaluated like normal procedural code (e.g., inside an `always` block). Useful for checking conditions right now (e.g., "if this signal goes high, data must not be X").
*   **Concurrent Assertions**: Evaluated continuously over time, synchronous to a clock. Essential for checking protocol timing (e.g., "After a request, an acknowledge must arrive within 5 cycles").

```mermaid
sequenceDiagram
    participant clk
    participant valid
    participant ready
    Note over valid, ready: Concurrent Assertion Check
    valid->>clk: posedge (valid=1)
    clk-->>ready: Wait 1 to 3 cycles
    ready-->>clk: posedge (ready=1)
    Note over valid, ready: PASS if ready=1 in time
```

## 5. Functional Coverage

While code coverage tells you what lines of RTL executed, **Functional Coverage** tells you if the *features* of the design were tested.

*   **Covergroup**: A construct that encapsulates coverage definitions.
*   **Coverpoint**: Specifies a specific variable or expression to measure.
*   **Bins**: Categorize the values of a coverpoint. For an 8-bit address, you might group bins into `low`, `mid`, and `high` ranges rather than tracking all 256 exact values.
*   **Cross Coverage**: Measures combinations of coverpoints (e.g., Did we test 'write' to all 'address ranges', and 'read' to all 'address ranges'?).
