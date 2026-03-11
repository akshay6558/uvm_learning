# Checkpoint 08 Solutions: Coverage and Integration

**Instructions:**
Compare your answers with these solutions to evaluate your understanding.

---

### Question 1: Coverage Types
What is the difference between Functional Coverage and Code Coverage? Which one do we define using `covergroup`?

**Solution:**
Code Coverage measures the amount of source code executed by tests, while Functional Coverage measures the functional behavior exercised by tests (what functionality of the design has been tested). We define Functional Coverage using SystemVerilog `covergroup`.

### Question 2: Covergroup Bins
In SystemVerilog `covergroup`, what does a `bin` represent? Provide an example of a coverpoint measuring an 8-bit signal using bins for zero, small values [1:10], and the maximum value 255.

**Solution:**
A `bin` acts as a bucket to collect and measure specific values or ranges of a `coverpoint`.

```systemverilog
covergroup my_cg;
  cp_data: coverpoint data {
    bins zero_val = {0};
    bins small_val = {[1:10]};
    bins max_val = {255};
  }
endgroup
```

### Question 3: The uvm_subscriber
What is the primary purpose of the `uvm_subscriber` class? Which pure virtual function must you implement when extending it?

**Solution:**
The `uvm_subscriber` is designed specifically to collect data for functional coverage. It has a built-in `uvm_analysis_imp` and requires implementing the pure virtual `write()` function to process incoming transactions.

### Question 4: Sampling
In your `axi_coverage.sv` file, exactly when is the `cg_axi_trans.sample()` method called? Who triggers this event?

**Solution:**
The `cg_axi_trans.sample()` method is called inside the implemented `write()` function. It is triggered when the connected monitor broadcasts a transaction to the subscriber's analysis port (which calls the subscriber's `write()` function).