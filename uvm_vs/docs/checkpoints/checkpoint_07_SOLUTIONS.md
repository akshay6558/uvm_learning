# Checkpoint 07 Solutions

---

### Question 1: Monitor Role vs Driver Role
What is the primary difference in how a Monitor interacts with a virtual interface compared to a Driver? Why is this distinction important?

**Solution:**
A Driver actively drives signals onto the physical interface (wiggling pins based on transaction data). A Monitor passively observes signals, never driving them. It only reads the pins to construct transaction objects. This distinction is important for reusability. An active agent can be swapped for a passive one (e.g., in a system-level testbench), but the passive monitor will continue functioning without interfering with the DUT's behavior.

---

### Question 2: TLM Analysis Ports
If a Monitor broadcasts a transaction using `uvm_analysis_port::write()`, but NO components (like scoreboards or coverage collectors) are connected to that port, what happens?

**Solution:**
c) The transaction is safely ignored and the simulation continues. Analysis ports operate on a publish-subscribe model. The publisher (Monitor) broadcasts the transaction regardless of who is listening. If 0 listeners exist, the `write()` function simply returns immediately without blocking or crashing.

---

### Question 3: Scoreboard Implementation Ports
When connecting multiple monitors to a single scoreboard (e.g., an expected path and an actual path), why must you use macros like `` `uvm_analysis_imp_decl(_actual) `` instead of standard `uvm_analysis_imp`?

**Solution:**
A standard `uvm_analysis_imp` expects a function named `write(t)` in the parent component. SystemVerilog doesn't support function overloading (having multiple functions with the same name). If a scoreboard had two standard `uvm_analysis_imp`s connected to two different monitors, they would both call the same `write(t)` function! The `uvm_analysis_imp_decl` macro generates specialized TLM classes that allow the scoreboard to implement differently named functions (e.g., `write_expected(t)` and `write_actual(t)`).

---

### Question 4: uvm_subscriber vs uvm_component
What is the primary benefit of inheriting from `uvm_subscriber` instead of a plain `uvm_component` when building a coverage collector?

**Solution:**
It provides built-in TLM connectivity. A `uvm_subscriber` automatically contains a `uvm_analysis_export` named `analysis_export` and defines a pure virtual `write(t)` method that you MUST implement. It saves boilerplate code compared to creating a `uvm_component`, declaring an `imp` port, instantiating it, and hooking it up manually.

---

### Question 5: Functional Coverage Triggering
In a UVM coverage component, what specific method is typically called to trigger the sampling of a SystemVerilog `covergroup`? Where is this method usually called from?

**Solution:**
The method `covergroup_name.sample()` is used to trigger sampling. This method is typically called from within the `write(t)` function of the coverage subscriber. When the monitor broadcasts a new transaction, it arrives via `write()`, which copies the data to local variables and then calls `sample()` to capture the coverage.

---

**Self-Assessment:** How did you do? If you missed any, review `docs/concepts/02_monitor_architecture.md`, `03_scoreboard_design.md`, and `04_coverage_subscriber.md` before proceeding to the code implementations!
