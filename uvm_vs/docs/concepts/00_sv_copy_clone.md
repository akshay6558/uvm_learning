# Concept 0: SystemVerilog Copy vs. Clone

## Understanding Memory Allocation and Handles

In SystemVerilog, variables holding classes are **handles** (pointers) to the actual object memory. When you assign one handle to another, you are NOT copying the object; you are merely pointing to the same memory location.

```systemverilog
axi_transaction tx1 = new(); // tx1 points to object A
tx1.addr = 32'h100;

axi_transaction tx2;
tx2 = tx1;                   // tx2 now points to object A!
tx2.addr = 32'h200;          // Both tx1 and tx2 show addr = 32'h200
```

To create an independent copy, we must copy the object contents.

### 1. Shallow Copy

A shallow copy creates a new object and copies all the primary properties. However, if the object contains handles to *other* objects, those handles are copied, not the inner objects themselves. This means the copied object still points to the same inner objects as the original.

**Syntax:** `tx2 = new tx1;`

```mermaid
graph LR
    A[tx1 Handle] --> B(Outer Object)
    B --> |int addr| C{32'h100}
    B --> D(Inner Handle)
    D --> E(Inner Object)

    F[tx2 Handle] --> G(New Outer Object)
    G --> |int addr| H{32'h100}
    G --> I(Copied Inner Handle)
    I --> E(Inner Object)

    style E fill:#f9f,stroke:#333,stroke-width:2px
```

*In shallow copy, both `tx1` and `tx2` point to the SAME `Inner Object` in memory. Modifying `tx2.inner.value` will change `tx1.inner.value`!*

### 2. Deep Copy

A deep copy creates a new object, copies primary properties, AND creates new instances of all nested inner objects, recursively copying their values.

**Syntax:** Must be implemented manually, usually via a custom `copy()` method. UVM automates this via field macros or overriding `do_copy()`.

```systemverilog
class Outer;
  int addr;
  Inner inner_obj;

  // Custom deep copy function
  function void copy(Outer rhs);
    this.addr = rhs.addr;
    this.inner_obj = new();             // Create new inner object
    this.inner_obj.val = rhs.inner_obj.val; // Copy inner values manually
  endfunction
endclass
```

```mermaid
graph LR
    A[tx1 Handle] --> B(Outer Object)
    B --> |int addr| C{32'h100}
    B --> D(Inner Handle)
    D --> E(Inner Object 1)

    F[tx2 Handle] --> G(New Outer Object)
    G --> |int addr| H{32'h100}
    G --> I(New Inner Handle)
    I --> J(New Inner Object 2)

    style E fill:#bbf,stroke:#333,stroke-width:2px
    style J fill:#fbb,stroke:#333,stroke-width:2px
```

*In deep copy, `tx1` and `tx2` are completely independent.*

### 3. Clone

Cloning is a two-step process:
1.  **Allocate** a new object of the same type (calling `new`).
2.  **Copy** the contents from the original object to the new object (usually via deep copy).

In UVM, `.clone()` is a built-in virtual method that returns a base class handle (`uvm_object`), so you often need to **$cast** it back to your derived type.

```systemverilog
uvm_object obj = tx1.clone();
$cast(tx2, obj);

// Short-hand:
$cast(tx2, tx1.clone());
```

## Summary Table

| Feature | Assignment (`=`) | Shallow Copy (`new`) | Deep Copy | Clone |
| :--- | :--- | :--- | :--- | :--- |
| **New Object Created?** | No | Yes (Outer only) | Yes (Outer & Inner) | Yes (Outer & Inner) |
| **Inner Objects Copied?** | N/A | No (Shares references) | Yes | Yes |
| **Returns Type** | Same Type | Same Type | Void (usually modifies `this`) | Base Type (`uvm_object`) |
| **Requires $cast?** | No | No | No | Yes |

## Notes Section (Fill as you learn):

### Questions I had:
1. Why does UVM `.clone()` require `$cast`?
   - Answer: `.clone()` is defined in `uvm_object` and returns a `uvm_object` handle. Because `axi_transaction` is derived from `uvm_object`, we must downcast the base handle to access derived properties.

### Ah-ha moments:
1.

### Things to remember:
1. Always use deep copy/clone when putting transactions into a scoreboard or queue, otherwise the monitor will overwrite the data you just saved!
