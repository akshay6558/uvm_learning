# Checkpoint 7: Solutions

1. **What is the default value of an uninitialized class handle?**
   - **Answer:** `null`

2. **Why do we need the `virtual` keyword for class methods in SystemVerilog?**
   - **Answer:** To enable polymorphism. It ensures that when a derived class object is assigned to a base class handle, calling the method will execute the derived class's implementation, not the base class's implementation.

3. **Given `int q[$];`, what method removes and returns the first element of the queue?**
   - **Answer:** `q.pop_front();`

4. **When would you use an associative array over a dynamic array?**
   - **Answer:** When modeling sparse memory or when the index/key is not a contiguous range of integers (e.g., using a string or a 32-bit address as the key where only a few addresses are actually used).
