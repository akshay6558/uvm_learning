# Checkpoint 07 Solutions: Scoreboards and TLM

**Instructions:**
Compare your answers with these solutions to evaluate your understanding.

---

### Question 1: TLM Port Types
Explain the difference between a `uvm_analysis_port` and a `uvm_analysis_imp`. Which component typically instantiates which?

**Solution:**
A `uvm_analysis_port` is used to broadcast transactions out of a component. A monitor typically instantiates an analysis port and calls its `.write()` method.
A `uvm_analysis_imp` is the receiving end that implements the `.write()` function to process the incoming transaction. A scoreboard or coverage collector typically instantiates an analysis imp.

### Question 2: The Multiple Port Problem
Why do scoreboards often use `uvm_tlm_analysis_fifo` instead of directly implementing `uvm_analysis_imp`? What problem does the FIFO solve?

**Solution:**
Scoreboards often need to receive data from multiple sources (e.g., master agent and slave agent). SystemVerilog does not allow multiple `write()` functions with the same name. Using `uvm_tlm_analysis_fifo` avoids the need for complex `uvm_analysis_imp_decl` macros by providing a built-in `analysis_export` and allowing the scoreboard to retrieve items sequentially using `.get()` in the `run_phase`.

### Question 3: Scoreboard Data Flow
In the `axi_scoreboard.sv` exercise, why do we store the Write data in a `memory_model` associative array? What happens if a Read transaction comes in before any Write transaction has occurred at that address?

**Solution:**
We store the Write data in a `memory_model` associative array to serve as the reference (golden) model for expected data. This allows us to compare later Read transactions against the expected data. If a Read occurs before a Write, the scoreboard should either flag an error or use a default initialization value (like 0) depending on the verification plan requirements.

### Question 4: Code Implementation
Write a small code snippet showing how you would connect a monitor's `item_collected_port` (an analysis port) to a scoreboard's `m_master_fifo.analysis_export` inside an environment's `connect_phase`. Assume the monitor is instantiated as `m_agent.m_monitor` and scoreboard as `m_scoreboard`.

**Solution:**
```systemverilog
function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  // Connect the monitor's analysis port to the scoreboard's FIFO analysis export
  m_agent.m_monitor.item_collected_port.connect(m_scoreboard.m_master_fifo.analysis_export);
endfunction
```