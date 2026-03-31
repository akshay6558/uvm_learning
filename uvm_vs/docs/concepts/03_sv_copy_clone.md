# Concept 03: SV Copy and Clone

## Understanding Object Duplication
SystemVerilog objects are manipulated via handles (pointers). To duplicate the actual data and not just the handle, you must use a method that performs a true copy. There are two primary types:

1.  **Shallow Copy:** Creates a new object and copies the non-handle properties. If an object contains handles to other objects, the inner objects are NOT duplicated; only their handles are copied, so the new and original objects point to the same inner objects.
    -   Syntax: `new_obj = new original_obj;`

2.  **Deep Copy:** A custom method is needed to create a new object and recursively duplicate all inner objects as well, ensuring complete independence.

### Flowchart: Shallow vs Deep Copy

```mermaid
flowchart TD
    Original[Original Object\nHandle] --> Data(Properties)
    Original --> Inner[Inner Object\nHandle]

    Shallow[Shallow Copy\nHandle] -.-> Data
    Shallow -.-> Inner

    Deep[Deep Copy\nHandle] -.-> Data_Deep(New Properties)
    Deep -.-> Inner_Deep[New Inner Object\nHandle]

```

## The Clone Method
A `clone()` method typically wraps a deep copy operation. It allocates memory for a new object, calls the deep copy function, and returns a handle to the newly created, fully independent duplicate object. This is widely used in UVM for creating independent transaction objects.