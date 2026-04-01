# Concept 4: Copy vs. Clone in SystemVerilog and UVM

When dealing with objects (like transactions), simply assigning a handle `tr2 = tr1;` does **not** copy the object. It just makes `tr2` point to the exact same object in memory as `tr1`.

To actually duplicate an object, we need copying mechanisms.

## 1. Assignment (Not a copy!)
```systemverilog
Packet p1 = new();
Packet p2 = p1; // p2 points to the SAME memory as p1!
p2.data = 5;    // This also changes p1.data
```

## 2. Shallow Copy
Copies the object's top-level properties. However, if the object contains *handles* to other objects, only the handles are copied, not the inner objects themselves.
- Uses the `new` keyword with an existing object.

```systemverilog
Packet p1 = new();
Packet p2 = new p1; // p2 is a new object, with properties copied from p1
```

## 3. Deep Copy
Copies the object AND recursively creates new copies of any inner objects it points to. SystemVerilog doesn't have a built-in deep copy; you must write a `copy()` function manually.

```systemverilog
class Header;
  int id;
endclass

class Packet;
  int data;
  Header hdr;

  function new();
    hdr = new();
  endfunction

  // Custom deep copy function
  function void copy(Packet rhs);
    this.data = rhs.data;
    // Must explicitly copy the inner object
    this.hdr = new rhs.hdr;
  endfunction
endclass
```

## 4. The UVM `clone()` Approach
UVM standardizes object duplication using the `clone()` method.
`clone()` does two things:
1. **Creates** a new object of the same type (using the UVM factory).
2. **Copies** the data from the original object to the new one (by calling the object's `do_copy()` method).

Because `clone()` returns a base `uvm_object` handle, you **must cast** it to your specific class type.

```systemverilog
// In UVM
my_transaction tr1, tr2;

tr1 = my_transaction::type_id::create("tr1");
tr1.data = 100;

// Clone: Create + Copy
$cast(tr2, tr1.clone());
```

## Why is this important for UVM?
- **Monitors** capture data and must broadcast it to scoreboards. If a monitor just sends the handle, and then reuses that object for the next transaction, the scoreboard's data gets overwritten!
- Monitors must `clone()` the transaction before sending it out via analysis ports.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.