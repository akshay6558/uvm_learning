# Checkpoint 7: Scoreboards and Monitors

## Section 1: True or False
*Indicate whether each statement is True or False.*

1. A monitor's `uvm_analysis_port` will block execution if no component is connected to it.
   - [ ] True
   - [ ] False

2. A UVM scoreboard requires you to implement a `write` method for every `uvm_analysis_imp` connected to it.
   - [ ] True
   - [ ] False

3. A passive agent typically contains a sequencer, a driver, and a monitor.
   - [ ] True
   - [ ] False

## Section 2: Multiple Choice
*Select the best answer for each question.*

4. What is the primary purpose of a `uvm_scoreboard`?
   - A) To drive stimulus into the DUT.
   - B) To observe interface signals and convert them to transactions.
   - C) To verify DUT behavior by comparing actual responses with expected results.
   - D) To coordinate multiple sequencers running concurrently.

5. How does a monitor typically communicate with a scoreboard?
   - A) By calling a sequence using `start()`.
   - B) Using TLM analysis ports (`uvm_analysis_port.write()`).
   - C) Through a virtual interface (`vif.data = ...`).
   - D) Using `get_response()` from a sequencer.

## Section 3: Short Answer

6. What is the difference between an active agent and a passive agent? Why would you use a passive agent?

7. If a scoreboard needs to receive transactions from both a Master monitor and a Slave monitor, how do you handle the fact that both require a function named `write`? (Hint: Think about UVM macros for TLM ports).