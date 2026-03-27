# Concept 2: SystemVerilog OOP Basics

SystemVerilog Object-Oriented Programming (OOP) is the foundation of UVM. Everything in UVM is a class! Let's explore the core concepts.

## 1. Classes, Objects, and Handles

- **Class**: A blueprint or template. It defines properties (variables) and methods (functions/tasks).
- **Object**: A concrete instance of a class created in memory using `new()`.
- **Handle**: A pointer to an object in memory.

### Visualizing Handles and Objects

```mermaid
graph LR
    A[Handle `tr_h`] -->|Points to| B(Object in Memory)
    B --> C{id: 5}
    B --> D{data: 8'hA5}
```

```systemverilog
class transaction;
  int id;
  byte data;
endclass

transaction tr_h; // Handle created, but points to null!
tr_h = new();     // Object created in memory, handle points to it.
```

## 2. Inheritance

Inheritance allows you to create a new class (derived/child class) based on an existing class (base/parent class). The child inherits properties and methods from the parent.

```mermaid
classDiagram
    transaction <|-- axi_transaction
    class transaction{
      +int id
      +byte data
      +print()
    }
    class axi_transaction{
      +bit [31:0] addr
      +bit write_en
      +print()
    }
```

```systemverilog
class axi_transaction extends transaction;
  bit [31:0] addr;
  bit write_en;
  // id and data are inherited automatically!
endclass
```

## 3. Polymorphism and Virtual Methods

Polymorphism ("many forms") allows a parent class handle to point to a child class object. When a method is declared as `virtual`, SystemVerilog looks at the **object type** (not the handle type) to decide which method to execute.

```systemverilog
class base_packet;
  virtual function void print();
    $display("Base Packet");
  endfunction
endclass

class error_packet extends base_packet;
  function void print();
    $display("Error Packet");
  endfunction
endclass

base_packet b_h;
error_packet e_h;

initial begin
  e_h = new();
  b_h = e_h; // Parent handle points to child object

  b_h.print(); // Prints "Error Packet" because print() is virtual!
end
```

## 4. Casting (`$cast`)

You can implicitly assign a child object to a parent handle. But assigning a parent handle back to a child handle requires a dynamic cast (`$cast`) to ensure it's safe.

```systemverilog
base_packet b_h;
error_packet e_h1, e_h2;

initial begin
  e_h1 = new();
  b_h = e_h1; // Implicit upcast (Safe)

  // e_h2 = b_h; // Compile ERROR! Cannot assign base handle to child handle

  if ($cast(e_h2, b_h)) begin
    $display("Cast successful!");
  end else begin
    $display("Cast failed!");
  end
end
```

## 5. Encapsulation

Encapsulation hides internal data and methods from external access.

- **`local`**: Only accessible within the same class. Not visible to child classes.
- **`protected`**: Accessible within the same class AND its child classes.
- **`public` (default)**: Accessible from anywhere.

```systemverilog
class secure_data;
  local bit [31:0] secret_key;       // Only this class
  protected int error_count;         // This class + children
  bit [7:0] public_data;             // Anyone
endclass
```
