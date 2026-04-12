# Checkpoint 07: SystemVerilog Foundation (Solutions)

**Q1: What is the output of the following code snippet? Explain why.**
```systemverilog
class MyClass;
  int val;
endclass

module tb;
  initial begin
    MyClass obj1 = new();
    MyClass obj2;
    obj1.val = 5;
    obj2 = obj1;
    obj2.val = 10;
    $display("obj1.val = %0d", obj1.val);
  end
endmodule
```
*Solution:* The output will be `obj1.val = 10`. In SystemVerilog, `obj2 = obj1` does not copy the object. It only assigns the handle (pointer). Both `obj1` and `obj2` point to the exact same object in memory, so changing `obj2.val` also changes what `obj1.val` sees.

**Q2: What is the difference between a Queue and a Dynamic Array? When would you use one over the other?**
*Solution:*
*   **Queue (`[$]`):** Can dynamically grow and shrink during simulation. Optimized for adding/removing elements at the front and back (`push_back`, `pop_front`). Used frequently for FIFOs, mailboxes, and storing streams of transactions.
*   **Dynamic Array (`[]`):** Sized at runtime using `new[size]`. Once sized, you cannot easily add or remove single elements without reallocating and copying the whole array. Used when the size is unknown at compile time but remains relatively static once determined.

**Q3: In a class containing a handle to another class, what happens during a shallow copy vs. a deep copy?**
*Solution:*
*   **Shallow Copy (`new obj`):** Copies all class properties. However, if a property is an object handle, only the *handle* is copied. The new object and the old object will both point to the *same* inner object.
*   **Deep Copy (custom `copy` method):** Copies all class properties AND creates new instances of any nested objects, copying their values recursively. The new object is completely independent of the old object.

**Q4: Explain the difference between an Immediate Assertion and a Concurrent Assertion.**
*Solution:*
*   **Immediate Assertion:** Evaluates immediately like an `if` statement within procedural code (e.g., `always_comb`, `initial`). It does not depend on a clock edge.
*   **Concurrent Assertion:** Describes behavior over time (temporal logic). It is evaluated concurrently with the design based on a specific clock edge (e.g., `always @(posedge clk)`). Used to check protocol timing (e.g., "if REQ is high, ACK must be high within 3 cycles").
