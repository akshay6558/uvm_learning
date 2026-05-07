# Concept 0c: SystemVerilog Copy & Clone

In verification, you frequently need to duplicate transactions (e.g., passing a transaction to both a driver and a scoreboard). Understanding *how* objects are copied is critical to avoid accidental data corruption.

### 1. Object Handles (Reference Assignment)
Assigning one handle to another does **not** copy the object. Both handles point to the exact same memory location.

```systemverilog
Packet p1 = new();
Packet p2 = p1; // p2 points to the SAME object as p1
p2.id = 5;      // p1.id is now ALSO 5
```

### 2. Shallow Copy
Creates a new object and copies the top-level properties from the original object to the new one.
- Uses the `new` operator: `obj2 = new obj1`.
- **Warning:** If the object contains handles to *other* objects (e.g., an inner class), only the handle is copied. Both objects will share the inner object.

```systemverilog
Packet p1 = new();
Packet p2 = new p1; // Shallow copy
```

### 3. Deep Copy
Creates a completely independent replica of the object, including all nested objects.
- SystemVerilog does not have a built-in deep copy operator.
- You must write a custom `copy()` method.
- UVM provides macros (`` `uvm_field_* ``) and the `do_copy()` mechanism to standardize this.

```systemverilog
// Custom deep copy implementation
function Packet copy();
  Packet p = new();
  p.id = this.id;
  p.header = new();         // Create new inner object
  p.header.len = this.header.len; // Copy inner values
  return p;
endfunction

Packet p1 = new();
Packet p3 = p1.copy(); // Independent deep copy
```

### 4. Clone
Cloning is a two-step process:
1. Create an object of the exact same type.
2. Perform a deep copy into it.
UVM provides the `clone()` method out-of-the-box (if `do_copy` is implemented).
