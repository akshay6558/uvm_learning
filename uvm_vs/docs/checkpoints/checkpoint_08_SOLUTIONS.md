# Checkpoint 08: SOLUTIONS - Copy/Clone & Data Structures

## ✅ Question Answers

### 1. What is the difference between a shallow copy and a deep copy?
**Answer:** A **shallow copy** duplicates an object's main properties but only copies the handles of any nested objects, meaning both the original and the copy point to the same sub-objects. A **deep copy** creates completely independent duplicates of the main object AND all of its nested objects.

### 2. Why is shallow copying dangerous in UVM testbenches?
**Answer:** Because testbenches frequently use objects (like transactions). If multiple components (like a driver and a scoreboard) hold references to a shallow-copied object, changing a sub-property in one component will unintentionally affect the other components' copy, leading to subtle and hard-to-find bugs.

### 3. What is the main difference between a Queue and a Dynamic Array?
**Answer:** A **Queue** is designed for adding and removing elements dynamically from either the front or the back (like a FIFO). A **Dynamic Array** is a contiguous block of memory whose size is set dynamically at runtime, but its size is generally fixed once allocated (unless re-allocated). Queues are better for scoreboards/FIFOs, while dynamic arrays are better for fixed-size payloads.

### 4. When would you choose to use an Associative Array over a Dynamic Array?
**Answer:** When you need a "sparse" memory map where the index keys are non-contiguous (e.g., addressing a 4GB memory space where only a few addresses are used) or when the keys are not integers (e.g., using strings as dictionary keys). Dynamic arrays require contiguous memory allocation from index 0.

## ✅ Code Analysis Solutions

```systemverilog
class Address;
  int id = 5;
endclass

class Packet;
  int data = 10;
  Address addr_h;
  function new();
    addr_h = new();
  endfunction
endclass

Packet p1, p2;

initial begin
  p1 = new();
  p2 = new p1;
  p2.addr_h.id = 99;
  $display("p1 id = %0d", p1.addr_h.id);
end
```

**Printed Output:** `p1 id = 99`

**Explanation:** The statement `p2 = new p1;` performs a shallow copy. This copies the `data` property but only copies the `addr_h` handle. As a result, both `p1` and `p2` point to the same `Address` object in memory. When `p2.addr_h.id` is changed to 99, `p1.addr_h.id` also reflects this change.
