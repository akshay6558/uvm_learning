# Slide Deck: SystemVerilog Foundations for UVM

---
## Slide 1: Welcome to UVM Pre-requisites
* **Goal:** Master the SystemVerilog constructs essential for Universal Verification Methodology (UVM).
* **Topics:**
  1. Object-Oriented Programming (OOP)
  2. Data Structures
  3. Copy vs. Clone
  4. Assertions & Coverage

---
## Slide 2: OOP - The Heart of UVM
* UVM is entirely built on OOP. Testbenches are dynamic, not static modules.
* **Classes:** The blueprints (e.g., `uvm_driver`, `uvm_sequence_item`).
* **Objects:** Dynamically allocated instances created during simulation.
* **Handles:** Safe pointers used to pass objects around the testbench.

---
## Slide 3: Polymorphism
* **What is it?** "Many forms." A single handle type can represent different underlying object types.
* **Why it matters in UVM:** UVM uses base classes heavily (e.g., passing any sequence item through a generic sequencer).
* **Mechanism:** Achieved using `virtual` methods.

---
## Slide 4: Data Structures
* **Queues (`[$]`):** Perfect for FIFOs, scoreboards, and sequence item buffers.
* **Dynamic Arrays (`[]`):** Good for variable-sized payloads in packets.
* **Associative Arrays (`[type]`):** Essential for sparse memory modeling (e.g., tracking memory writes across a huge address space).

---
## Slide 5: The Copy Problem
* **Shallow Copy (`new` operator):** Copies handles, not the objects they point to. Shared state = Bugs!
* **Deep Copy:** Recursively allocating new objects for every nested handle.
* **UVM Context:** UVM automates deep copying via the `copy()` and `clone()` methods using field macros, but understanding the *why* is critical.

---
## Slide 6: Assertions
* **Immediate:** `assert (a == b) else $error(...)` -> Procedural, checks state right now.
* **Concurrent:** `property p; @(posedge clk) req |-> ##[1:3] ack; endproperty` -> Temporal, checks behavior over time.
* Used heavily in interfaces and monitors to catch protocol violations early.

---
## Slide 7: Functional Coverage
* How do we know we are done testing?
* **Covergroups:** Define what needs to be sampled.
* **Coverpoints:** Specific variables (e.g., address ranges).
* **Cross Coverage:** The intersection of conditions (e.g., Write operation AND specific address range).

---
## Slide 8: Next Steps
1. Review documentation in `docs/concepts/`
2. Complete hands-on practice in `phase0_sv_foundations/`
3. Take Checkpoint 00 to verify readiness for Phase 1!
