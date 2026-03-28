# Concept 4: SystemVerilog Copy & Clone

When working with objects in SystemVerilog, understanding how to duplicate them is critical. Simply assigning one handle to another does not create a new object; it just creates a second pointer to the same object in memory. To create a true duplicate, you must perform a copy. There are two types of copies: **Shallow Copy** and **Deep Copy**.

## 1. Assignment (Not a copy!)

```systemverilog
class my_class;
  int data;
endclass

my_class obj1 = new();
my_class obj2;

initial begin
  obj1.data = 10;
  obj2 = obj1; // Both handles point to the exact same object
  obj2.data = 20;
  $display(obj1.data); // Prints 20! Changing obj2 changed obj1.
end
```

## 2. Shallow Copy

A shallow copy creates a new object and copies the values of all properties from the original object to the new object.

**The Catch:** If the object contains handles to *other* objects (nested objects), only the *handles* are copied, not the objects they point to. Therefore, both the original and the new object will share the same nested objects.

*   You perform a shallow copy using the `new` operator with an existing object handle.

```mermaid
graph TD
    subgraph Original Object
        A1(Primitive Data: int x = 5)
        A2(Nested Handle)
    end

    subgraph Nested Object
        N(Data: int y = 10)
    end

    subgraph New Object (Shallow Copy)
        B1(Primitive Data: int x = 5)
        B2(Nested Handle)
    end

    A2 --> N
    B2 --> N
```

```systemverilog
class inner_class;
  int val;
endclass

class outer_class;
  int data;
  inner_class inner_obj;

  function new();
    inner_obj = new();
  endfunction
endclass

outer_class obj1 = new();
outer_class obj2;

initial begin
  obj1.data = 1;
  obj1.inner_obj.val = 100;

  // Shallow Copy
  obj2 = new obj1;

  obj2.data = 2; // obj1.data remains 1 (primitives are separate)
  obj2.inner_obj.val = 200; // obj1.inner_obj.val becomes 200! (shared nested object)
end
```

## 3. Deep Copy

A deep copy creates a new object and recursively copies all nested objects as well. The resulting object is a completely independent duplicate of the original object, sharing nothing in memory.

*   SystemVerilog does not have a built-in deep copy operator. You must manually implement a `copy()` function within your class to handle deep copying.

```mermaid
graph TD
    subgraph Original Object
        A1(Primitive Data: int x = 5)
        A2(Nested Handle)
    end

    subgraph Original Nested Object
        N1(Data: int y = 10)
    end

    subgraph New Object (Deep Copy)
        B1(Primitive Data: int x = 5)
        B2(Nested Handle)
    end

    subgraph New Nested Object
        N2(Data: int y = 10)
    end

    A2 --> N1
    B2 --> N2
```

```systemverilog
class inner_class;
  int val;

  // Custom deep copy method
  function inner_class copy();
    inner_class c = new();
    c.val = this.val;
    return c;
  endfunction
endclass

class outer_class;
  int data;
  inner_class inner_obj;

  function new();
    inner_obj = new();
  endfunction

  // Custom deep copy method
  function outer_class copy();
    outer_class c = new();
    c.data = this.data;
    c.inner_obj = this.inner_obj.copy(); // Recursively call copy on nested object
    return c;
  endfunction
endclass

outer_class obj1 = new();
outer_class obj2;

initial begin
  obj1.data = 1;
  obj1.inner_obj.val = 100;

  // Deep Copy
  obj2 = obj1.copy();

  obj2.data = 2;
  obj2.inner_obj.val = 200;

  $display(obj1.inner_obj.val); // Prints 100! Complete separation.
end
```

## 4. Clone in UVM

In UVM, you often see the term "clone". Cloning is a specific two-step process:
1.  **Create** an object of the same type.
2.  **Copy** the data from the source object to the new object (usually via the `copy()` method).

UVM provides a built-in `clone()` method that relies on your implementation of `do_copy()` to achieve a deep copy.
