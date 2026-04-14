# SystemVerilog Object Copying: Shallow vs. Deep Copy

Understanding how objects are copied is critical in UVM to avoid unintended side effects where multiple handles point to the same internal objects.

## 1. Assignment (Handle Copy)

When you assign one object handle to another, you are NOT copying the object. You are copying the pointer. Both handles now point to the exact same memory location.

```systemverilog
packet p1 = new();
packet p2;
p2 = p1; // p2 and p1 point to the SAME object.
```

## 2. Shallow Copy

A shallow copy creates a new object and copies all properties from the original object to the new one.
**The Catch:** If the object contains handles to *other* objects, only the handles are copied, not the internal objects.

*   **Syntax:** `p2 = new p1;`

```mermaid
blockDiagram
  block p1_handle
  block p2_handle

  block p1_obj["Packet Object 1"] {
    data["data = 5"]
    inner_hnd["inner_handle"]
  }

  block p2_obj["Packet Object 2"] {
    data2["data = 5"]
    inner_hnd2["inner_handle"]
  }

  block inner_obj["Inner Object"] {
    val["val = 10"]
  }

  p1_handle --> p1_obj
  p2_handle --> p2_obj
  inner_hnd --> inner_obj
  inner_hnd2 --> inner_obj
```
*Notice how both p1's and p2's inner handles point to the same inner object.*

## 3. Deep Copy

A deep copy creates a new object and recursively copies all properties, including creating new copies of any internal objects. SystemVerilog does not have a built-in deep copy operator; you must implement a custom `copy()` method.

```systemverilog
class inner_class;
  int val;
  function void copy(inner_class rhs);
    this.val = rhs.val;
  endfunction
endclass

class packet;
  int data;
  inner_class inner;

  function new();
    inner = new();
  endfunction

  // Custom deep copy method
  function void copy(packet rhs);
    this.data = rhs.data;
    // Deep copy the internal object
    this.inner.copy(rhs.inner);
  endfunction
endclass
```

```mermaid
blockDiagram
  block p1_handle
  block p2_handle

  block p1_obj["Packet Object 1"] {
    data["data = 5"]
    inner_hnd["inner_handle"]
  }

  block p2_obj["Packet Object 2"] {
    data2["data = 5"]
    inner_hnd2["inner_handle"]
  }

  block inner_obj1["Inner Object 1"] {
    val["val = 10"]
  }

  block inner_obj2["Inner Object 2"] {
    val2["val = 10"]
  }

  p1_handle --> p1_obj
  p2_handle --> p2_obj
  inner_hnd --> inner_obj1
  inner_hnd2 --> inner_obj2
```

## 4. The UVM `clone()` Concept

In UVM, you often need to create a copy of an object without knowing its specific type beforehand. The standard UVM pattern is to provide a virtual `clone()` method.
`clone()` typically does two things:
1.  Creates a new object of the correct type (`new`).
2.  Calls the `copy()` method to copy the contents.
