---
marp: true
theme: default
class: lead
paginate: true
backgroundColor: #fff
---

# SystemVerilog Foundations for UVM
## Phase 0 Learning Journey

---

# Why SystemVerilog?

UVM (Universal Verification Methodology) is built entirely on SystemVerilog classes.
To master UVM, you must first master the underlying SV features:

- **OOP** (Classes, Inheritance, Polymorphism)
- **Data Structures** (Queues, Associative Arrays)
- **Object Manipulation** (Copy vs. Clone)
- **Verification Constructs** (Assertions, Coverage)

---

# OOP: Classes & Objects

```systemverilog
class packet;
  rand bit [31:0] addr;

  virtual function void display();
    $display("Addr: %0h", addr);
  endfunction
endclass
```

- **Class:** A blueprint.
- **Object:** An instance of that class created with `new()`.
- **virtual:** Allows derived classes to override methods (Polymorphism).

---

# Polymorphism Visualized

```mermaid
classDiagram
    class base_packet {
        +display() virtual
    }
    class axi_packet {
        +display() override
    }
    base_packet <|-- axi_packet
```
*A base handle pointing to an `axi_packet` object will call the overridden `display()` method!*

---

# Data Structures in SV

- **Dynamic Arrays (`[]`):** Contiguous memory, resizable. Good for payloads.
- **Queues (`[$]`):** Like dynamic arrays but optimized for pushing/popping. Good for FIFOs and transaction lists.
- **Associative Arrays (`[type]`):** Key-value pairs (Hash maps). Excellent for memory modeling (sparse memory).

```systemverilog
bit [7:0] memory_map[bit[31:0]]; // Sparse 4GB memory map!
```

---

# Copy vs. Clone

- **Shallow Copy (`pkt2 = new pkt1;`):** Copies base properties, but object handles point to the *same* instance.
- **Deep Copy (Custom `copy()`):** Explicitly creates new instances of inner objects.
- **Clone (`clone()`):** A one-step process to allocate a new object and perform a deep copy into it. Essential in UVM!

---

# Assertions & Coverage

- **SVA (SystemVerilog Assertions):** Check temporal logic mathematically. Catch bugs exactly when they happen.
  `req |-> ##[1:3] ack;`
- **Functional Coverage:** Measure *what* features of your design have been tested.
  `covergroup`, `coverpoint`, `bins`.

---

# Ready for UVM!

Once you are comfortable with these SV topics, moving into UVM components and transaction passing becomes much easier.
