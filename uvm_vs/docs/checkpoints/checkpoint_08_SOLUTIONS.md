# Checkpoint 8 Solutions: Scoreboard Design

1. **What macro is used to create distinct TLM implementation ports so a scoreboard can have multiple `write` functions?**
   - The `uvm_analysis_imp_decl(_suffix)` macro. It creates a new port type (e.g., `uvm_analysis_imp_suffix`) that maps to a `write_suffix()` method.

2. **Briefly describe the typical flow inside a scoreboard when an "actual" transaction is received.**
   - The scoreboard checks if an expected transaction is available (usually in a queue/FIFO). If available, it pops the expected transaction, compares it with the received actual transaction, and logs the match/mismatch result.

3. **Why is it beneficial to use `t.compare(exp)` rather than manually comparing every field inside the scoreboard?**
   - Using `compare()` delegates the comparison logic to the transaction class itself (via `do_compare()`), making the scoreboard cleaner and more reusable. If new fields are added to the transaction, only `do_compare()` needs updating, not the scoreboard.
