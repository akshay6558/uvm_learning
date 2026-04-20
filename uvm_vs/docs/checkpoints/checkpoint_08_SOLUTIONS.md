# Checkpoint 08: UVM Architecture Fundamentals - SOLUTIONS

## Objective
Assess your understanding of the UVM component hierarchy, phase execution, and advanced handles.

## Questions

### Q1: Config DB Mechanics
What happens if you call `uvm_config_db::get(...)` in a component, but no corresponding `uvm_config_db::set(...)` was ever called for that specific path and field name? How should you handle this?

**Solution:**
The `get()` function will return `0` (false), and the reference variable passed to it will remain unmodified (often `null` for objects/interfaces).

You must *always* check the return value of `get()`. If the configuration is mandatory for the component to function (like a virtual interface), you should throw a fatal error using `if (!uvm_config_db::get(...)) `uvm_fatal(...)`.

---

### Q2: Component vs Object
You are building a testbench and need to create a coverage collector. Should this collector extend from `uvm_component` or `uvm_object`? Why?

**Solution:**
It should extend from **`uvm_component`** (typically `uvm_subscriber`). A coverage collector needs to exist for the entire duration of the simulation, it needs to be connected to a monitor (via the `connect_phase`), and it collects data during the `run_phase`. It requires the static hierarchy and phase mechanisms provided by `uvm_component`.

---

### Q3: Phase Execution
Is it possible for the `run_phase` of an Agent to execute before the `build_phase` of its parent Environment? Explain why or why not based on UVM phase execution rules.

**Solution:**
**No, it is impossible.** UVM phases execute strictly in order. The `build_phase` (Phase 1) across the entire testbench must complete before the simulation moves on to the next phase. Furthermore, `build_phase` executes top-down, meaning the Environment is built before the Agent even exists. The `run_phase` (Phase 5) only begins after all previous setup phases are finished.

---

### Q4: Sequencer Casting
Why does UVM provide the `m_sequencer` handle by default instead of automatically providing a typed handle to your custom sequencer?

**Solution:**
The base `uvm_sequence` class is written generically so it can be reused across any project. At the time the UVM library was compiled, it had no knowledge of your specific, custom `axi_sequencer`. Therefore, it can only guarantee a handle to the base `uvm_sequencer_base` class. The user must explicitly declare the `p_sequencer` so the compiler knows the specific target type for the cast.
