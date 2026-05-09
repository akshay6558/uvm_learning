# Concept 5: SystemVerilog OOP Basics

## Object-Oriented Programming in SV

SystemVerilog introduced class-based OOP, which is the cornerstone of UVM.

### 1. Classes vs Objects vs Handles
- **Class:** A blueprint (like a struct with functions).
- **Object:** An instance of a class, dynamically allocated in memory using `new()`.
- **Handle:** A pointer to an object. By default, an uninitialized handle is `null`.

```systemverilog
class Transaction;
  int addr;
  function new();
    addr = 0;
  endfunction
endclass

Transaction t1;      // t1 is a handle (currently null)
t1 = new();          // Object created, t1 now points to it
```

### 2. Inheritance
A child class inherits properties and methods from a parent class using the `extends` keyword.

```systemverilog
class WriteTransaction extends Transaction;
  int data;
endclass
```

### 3. Polymorphism and Virtual Methods
To allow a parent handle to call a child's overridden method, the method in the parent class must be declared `virtual`.

```systemverilog
class Base;
  virtual function void print();
    $display("Base");
  endfunction
endclass

class Child extends Base;
  function void print(); // Override
    $display("Child");
  endfunction
endclass
```

### 4. Casting (`$cast`)
Used to safely assign a base class handle to a derived class handle, checking at runtime if the base handle actually points to a derived object.

```systemverilog
Base b;
Child c1, c2;
c1 = new();
b = c1; // Upcast: Always legal
$cast(c2, b); // Downcast: Checked at runtime
```
