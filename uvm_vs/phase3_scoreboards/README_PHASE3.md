# Phase 3: Scoreboards and Data Verification

## 🎯 Goal
Master the implementation of UVM scoreboards to automatically verify data correctness in the testbench.

## 📚 What You Will Learn
1. **TLM (Transaction Level Modeling) Analysis Ports**: How components broadcast and receive transactions without knowing each other.
2. **Scoreboard Architecture**: Separating the comparison logic from the data gathering.
3. **Reference Models**: Predicting expected behavior (e.g., maintaining a memory array to track AXI writes and reads).
4. **Data Structures**: Using associative arrays (hashes) and queues to store expected data and manage out-of-order responses.

## 📂 Files to Complete
- `axi_scoreboard.sv`: Implement the main scoreboard logic. Look for the `// TODO` comments!
- `axi_env.sv`: Review this file to understand how the monitors are connected to the scoreboard using TLM analysis ports.

## 🛠️ Tasks
1. Complete the TODOs in `axi_scoreboard.sv`.
2. Compare your implementation with `axi_scoreboard_SOLUTIONS.sv`.
3. Complete `checkpoint_07.md` and check your answers.

## 💡 Pro Tip
A scoreboard is only as good as its reference model. Always ensure your scoreboard's understanding of the expected state matches the intent of the protocol!
