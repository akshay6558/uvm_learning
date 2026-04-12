# Checkpoint 07: SystemVerilog Foundation

Test your understanding of core SystemVerilog constructs before moving on to UVM.

## Questions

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

**Q2: What is the difference between a Queue and a Dynamic Array? When would you use one over the other?**

**Q3: In a class containing a handle to another class, what happens during a shallow copy vs. a deep copy?**

**Q4: Explain the difference between an Immediate Assertion and a Concurrent Assertion.**
