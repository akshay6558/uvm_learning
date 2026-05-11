# Checkpoint 7 Solutions: TLM Analysis Ports

## 1. What is the fundamental difference between a `uvm_analysis_port` and a standard task/function call for passing data?
**Answer:** A `uvm_analysis_port` implements a publish/subscribe pattern. The component sending the data (calling `.write()`) does not need to know *who* or *how many* components are receiving the data. With a standard function call, the caller must have a direct handle to the receiving object and call its specific method.

## 2. Can a single `uvm_analysis_port` be connected to multiple `uvm_analysis_export`s? What happens when `write()` is called on the port in this scenario?
**Answer:** Yes, it can be connected to zero, one, or multiple exports. When `.write(trans)` is called on the port, UVM automatically calls the `write(trans)` method sequentially on every connected subscriber.

## 3. If a component uses an `uvm_analysis_imp`, what method *must* that component implement?
**Answer:** It must implement a `write()` function matching the signature defined by the imp (usually `virtual function void write(T trans)`).

## 4. Why do we often use `uvm_tlm_analysis_fifo` in scoreboards instead of a simple `uvm_analysis_imp`?
**Answer:** An `imp` requires processing the data *immediately* inside the `write()` function when it is called. A scoreboard often needs to compare transactions that arrive at different times (e.g., an expected transaction from a predictor arrives before the actual transaction from the monitor). A `fifo` buffers the transactions so the scoreboard can `get()` and compare them at its own pace in the `run_phase`.

## 5. In the standard `uvm_analysis_imp_decl` macro usage (e.g., `` `uvm_analysis_imp_decl(_monitor) ``), why do we need the suffix `_monitor`? In what situation is this essential?
**Answer:** The suffix allows us to define uniquely named write functions (e.g., `write_monitor()`). This is essential if a single component has *multiple* analysis IMPs receiving the same transaction type. Without suffixes, the compiler wouldn't know which `write()` function belongs to which IMP.
