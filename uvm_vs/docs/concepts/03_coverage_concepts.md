# Concept 3: Coverage Concepts

## What is Functional Coverage?

**Functional Coverage** measures *what* features or functions of the design have been exercised by the tests. It differs from code coverage (which measures lines of code executed). Functional coverage tracks whether specific scenarios, corner cases, and combinations of signals defined in the verification plan have actually occurred.

### Key Points:
- Answers the question: "Are we done testing?"
- User-defined based on the specification.
- 100% functional coverage is typically required for sign-off.

## Key Mechanisms in SystemVerilog

### 1. `covergroup`
A container for functional coverage definition. It encapsulates `coverpoint`s and `cross`es. It must be explicitly instantiated and sampled.

```systemverilog
covergroup axi_cg;
  // Coverage definitions go here
endgroup
```

### 2. `coverpoint`
Targets a specific variable or expression to measure which values it has taken.

```systemverilog
coverpoint txn.addr {
  bins low  = {[0:31]};
  bins mid  = {[32:63]};
  bins high = {[64:127]};
}
```

### 3. `bins`
Subsets of the possible values for a coverpoint. You explicitly define which value ranges or specific values you care about. If a value falls into a bin during sampling, that bin is "hit".

### 4. `cross`
Measures the occurrence of combinations of two or more coverpoints. Useful for verifying that, for example, a specific address range was hit *while* doing a write operation.

```systemverilog
cp_addr: coverpoint txn.addr;
cp_we: coverpoint txn.write_enable;
cr_addr_we: cross cp_addr, cp_we;
```

## UVM Coverage Collector (`uvm_subscriber`)

In UVM, coverage is often collected in a component derived from `uvm_subscriber`. A subscriber has a built-in `uvm_analysis_imp` (an analysis export implementation) which requires you to implement a `write()` function.

```systemverilog
class axi_coverage extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage)

  axi_seq_item req;

  covergroup axi_cg;
    // ...
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    axi_cg = new();
  endfunction

  // The write function is called whenever the monitor broadcasts a transaction
  function void write(axi_seq_item t);
    req = t;
    axi_cg.sample(); // Sample the covergroup with the new transaction data
  endfunction
endclass
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
