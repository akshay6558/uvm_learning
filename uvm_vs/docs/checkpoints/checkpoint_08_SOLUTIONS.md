# Checkpoint 8: Scoreboard Design - SOLUTIONS

## Task 1: Scoreboard Architecture

1. What are the two main components within a typical scoreboard?
   - Answer: The Predictor (or Reference Model) and the Comparator.

2. How does a scoreboard receive data from monitors?
   - Answer: Using `uvm_analysis_export` connected to `uvm_tlm_analysis_fifo`s. The monitors broadcast transactions via their `uvm_analysis_port`s.

3. What is the difference between handling in-order and out-of-order transactions in a scoreboard?
   - Answer: For in-order, you can push expected outputs into a simple queue (FIFO) and compare them sequentially with actual outputs. For out-of-order, you must store expected outputs in a searchable structure (like an associative array) keyed by an identifier (like an address or ID) to look them up when actual outputs arrive.

## Task 2: Predictor Logic

1. For a simple memory scoreboard, what data structure would you use to store expected data?
   - Answer: An associative array (e.g., `bit [31:0] expected_mem [bit [31:0]]`), using the address as the key.

2. If your DUT drops an input transaction without producing an output, how does the scoreboard detect this?
   - Answer: The expected transaction remains in the scoreboard's data structure (queue or associative array). In the `check_phase` or `report_phase`, the scoreboard checks if any expected transactions are left over and reports them as missing (memory leak/dropped packet).

## Task 3: Scoreboard Flow

1. In which UVM phase does the scoreboard typically compare transactions?
   - Answer: The `run_phase` (using a `forever` loop reading from the FIFOs). Verification of leftover items happens in the `check_phase`.

2. Why shouldn't a scoreboard rely on clock cycles?
   - Answer: Scoreboards operate at the Transaction Level (TLM), focusing on "what" happened rather than exactly "when" it happened. Relying on clock cycles tightly couples the scoreboard to the specific RTL timing, making it brittle and harder to reuse if the RTL timing changes. Timing checks belong in assertions or monitors.
