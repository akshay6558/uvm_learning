# Concept: Copy vs Clone

Understanding the difference between shallow copy, deep copy, and cloning is critical to avoid hard-to-debug data corruption issues in UVM.

## Shallow vs Deep Copy

When an object contains other object handles, simple assignment or shallow copy does not copy the nested objects.

### Visualizing Shallow vs Deep Copy

```mermaid
graph TD
    subgraph Shallow Copy
        Obj1(Original Object) --> Int1[Integer: 5]
        Obj1 --> Handle1(Handle to Nested)

        Obj2(Shallow Copy) --> Int2[Integer: 5]
        Obj2 --> Handle1

        note1[Both point to the same Nested object!]
    end

    subgraph Deep Copy
        ObjA(Original Object) --> IntA[Integer: 5]
        ObjA --> HandleA(Handle to Nested A)

        ObjB(Deep Copy) --> IntB[Integer: 5]
        ObjB --> HandleB(Handle to Nested B)

        note2[Nested object is also duplicated]
    end
```

## SystemVerilog Implementations

### Assignment (`=`)
Just copies the handle pointer. Both handles point to the exact same object.
`b = a;`

### Shallow Copy (`new`)
Copies properties. But for nested object handles, it only copies the handle pointer.
`b = new a;`

### Deep Copy (Custom `copy()` function)
You must write a custom function to copy properties AND allocate new objects for nested handles.
```systemverilog
function void copy(Base obj);
  this.data = obj.data;
  this.nested_obj = new();
  this.nested_obj.copy(obj.nested_obj);
endfunction
```

## Cloning

Cloning is a two-step process: Create a new object of the same type, then deep copy the contents into it. UVM provides macros to handle this automatically, but understanding the underlying mechanism is essential.

```systemverilog
function Base clone();
  Base c = new();
  c.copy(this);
  return c;
endfunction
```
