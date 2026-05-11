# Checkpoint 7: TLM Analysis Ports

## Questions

### 1. What is the fundamental difference between a `uvm_analysis_port` and a standard task/function call for passing data?
- Your answer:

### 2. Can a single `uvm_analysis_port` be connected to multiple `uvm_analysis_export`s? What happens when `write()` is called on the port in this scenario?
- Your answer:

### 3. If a component uses an `uvm_analysis_imp`, what method *must* that component implement?
- Your answer:

### 4. Why do we often use `uvm_tlm_analysis_fifo` in scoreboards instead of a simple `uvm_analysis_imp`?
- Your answer:

### 5. In the standard `uvm_analysis_imp_decl` macro usage (e.g., `` `uvm_analysis_imp_decl(_monitor) ``), why do we need the suffix `_monitor`? In what situation is this essential?
- Your answer:
