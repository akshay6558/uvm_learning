# Concept 02: SV OOP & Data Structures

## Object-Oriented Programming (OOP)
SystemVerilog introduces OOP features similar to C++ or Java, allowing you to model complex testbenches efficiently. Key concepts include:

- **Classes:** Blueprints for creating objects.
- **Objects:** Instances of classes.
- **Inheritance:** Deriving new classes from existing ones (`extends`).
- **Polymorphism:** Using base class handles to refer to derived class objects.

### Memory Map Visualization
```mermaid
graph TD
    A[Class Definition] --> B(Memory: Blueprint)
    C[Object 1] --> D{Instance in Memory}
    E[Object 2] --> F{Instance in Memory}
    A -. instantiation .-> C
    A -. instantiation .-> E
```

## Data Structures
SystemVerilog provides various data structures to manage collections of data:
- **Arrays:** Fixed-size and dynamic arrays.
- **Queues:** Variable-size arrays that can grow and shrink automatically. Useful for storing transactions.
- **Associative Arrays:** Sparse arrays indexed by values other than integers (e.g., strings). Useful for memory modeling.

### Flowchart: Choosing a Data Structure
```mermaid
flowchart TD
    Start[Do you know the size?]
    Start -->|Yes| Fixed[Fixed-size Array]
    Start -->|No| Dynamic[Do you need to add/remove frequently?]
    Dynamic -->|Yes| Queue[Queue]
    Dynamic -->|No| Associative[Are indices sparse or non-integer?]
    Associative -->|Yes| AssocArray[Associative Array]
    Associative -->|No| DynArray[Dynamic Array]
```