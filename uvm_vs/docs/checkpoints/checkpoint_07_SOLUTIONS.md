# Checkpoint 7 Solutions: Scoreboards and Monitors

## Section 1: True or False

1. A monitor's `uvm_analysis_port` will block execution if no component is connected to it.
   - [x] False
   - **Explanation:** Analysis ports have "broadcast" semantics. If nothing is connected, the `write()` call simply returns immediately. It is non-blocking.

2. A UVM scoreboard requires you to implement a `write` method for every `uvm_analysis_imp` connected to it.
   - [x] True
   - **Explanation:** If a component has a `uvm_analysis_imp`, it must provide the implementation for the `write()` function that gets called when the connected port broadcasts data.

3. A passive agent typically contains a sequencer, a driver, and a monitor.
   - [x] False
   - **Explanation:** A passive agent ONLY contains a monitor. It does not drive stimulus, so it doesn't need a driver or sequencer.

## Section 2: Multiple Choice

4. What is the primary purpose of a `uvm_scoreboard`?
   - **C) To verify DUT behavior by comparing actual responses with expected results.**
   - **Explanation:** The scoreboard acts as the primary checker, comparing predicted outputs against the actual outputs observed from the DUT.

5. How does a monitor typically communicate with a scoreboard?
   - **B) Using TLM analysis ports (`uvm_analysis_port.write()`).**
   - **Explanation:** Monitors use `uvm_analysis_port` to broadcast transaction-level objects to any listening components, like scoreboards.

## Section 3: Short Answer

6. What is the difference between an active agent and a passive agent? Why would you use a passive agent?
   - **Answer:** An active agent contains a sequencer, a driver, and a monitor, and is used to drive stimulus into the DUT. A passive agent contains only a monitor and is used to observe activity on an interface without driving any signals. You use a passive agent when you want to monitor traffic on a bus that is being driven by another component (like the DUT itself, or an active master agent in another part of the system).

7. If a scoreboard needs to receive transactions from both a Master monitor and a Slave monitor, how do you handle the fact that both require a function named `write`? (Hint: Think about UVM macros for TLM ports).
   - **Answer:** You use specific UVM macros to declare analysis implementations with different suffixes. For example, `uvm_analysis_imp_decl(_master)` and `uvm_analysis_imp_decl(_slave)`. This allows you to declare ports like `uvm_analysis_imp_master` and `uvm_analysis_imp_slave` in your scoreboard. You then implement functions named `write_master()` and `write_slave()` instead of just `write()`, resolving the naming conflict.