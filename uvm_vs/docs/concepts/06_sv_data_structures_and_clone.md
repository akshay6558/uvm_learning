# Concept 3: Data Structures and Copy/Clone Mechanics

## 🧱 Data Structures in SystemVerilog

In hardware, we use static arrays (e.g., `reg [7:0] my_ram [0:255]`). But verification requires flexible memory management.

### 1. Queues `[$]`

Queues act like dynamic arrays but offer built-in FIFO/LIFO operations. They can grow and shrink automatically.

**Use cases:** Buffers, tracking outstanding transactions, scoreboard reference models.

```systemverilog
int q[$];       // Declaration
q.push_back(5); // [5]
q.push_front(2);// [2, 5]
int val = q.pop_front(); // Returns 2, q becomes [5]
```

### 2. Dynamic Arrays `[]`

Dynamic arrays have no size initially. You define their size during runtime using `new[]`. You can also copy data easily.

**Use cases:** Packets of varying sizes (e.g., Ethernet payload).

```systemverilog
int da[];
da = new[5];      // Allocate 5 elements
da = new[10](da); // Grow to 10 elements, keeping the first 5
```

### 3. Associative Arrays `[index_type]`

Associative arrays are like Python dictionaries or hash maps. The index (key) does not have to be an integer (e.g., a string or an object handle) and does not have to be contiguous.

**Use cases:** Sparse memory models (e.g., a 4GB address space where only a few addresses are accessed).

```systemverilog
int sparse_mem[int];
sparse_mem[32'hFFFF_0000] = 8'hAA; // Allocate only for this specific address
```

## 🔄 Copy and Clone Mechanics

When working with objects (like a `uvm_sequence_item`), simply using `=` copies the *handle* (pointer), not the actual data. Modifying one handle modifies the object for both.

### 1. Assignment (`=`)

```systemverilog
Packet p1 = new();
p1.data = 10;
Packet p2 = p1;    // p2 and p1 point to the SAME object
p2.data = 20;      // p1.data is now 20!
```

### 2. Shallow Copy (`new p1`)

A shallow copy creates a new object and copies all the properties from the original object.
**Problem:** If the object contains *another object* (a handle to a subclass), only the handle is copied. Both objects will point to the same nested object.

```systemverilog
Packet p2 = new p1; // Creates a new object, copies primitives, but shares nested object handles.
```

### 3. Deep Copy (Custom `copy()` method)

To truly copy an object with all its nested objects, you need a Deep Copy. SystemVerilog doesn't have a built-in deep copy, so we implement a custom `copy()` method.

```systemverilog
class Packet;
  int id;
  Header h; // Nested object

  function void copy(Packet p);
    this.id = p.id;
    this.h = new(); // Create a new nested object
    this.h.data = p.h.data; // Copy its data
  endfunction
endclass
```

### 4. Clone (Custom `clone()` method)

`clone()` is a convenience method that does a Deep Copy and returns a handle to the newly created object.

```systemverilog
function Packet clone();
  Packet p_new = new();
  p_new.copy(this); // Call deep copy
  return p_new;
endfunction
```

## 📝 UVM Connection

In UVM, you rarely implement `copy()` or `clone()` manually. The `uvm_field` macros (e.g., `uvm_field_int`) automatically generate deep copy methods for your `uvm_sequence_item`. However, understanding *why* you need deep copy is vital when dealing with complex data structures.
