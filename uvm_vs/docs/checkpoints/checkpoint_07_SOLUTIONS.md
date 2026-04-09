# Checkpoint 07 Solutions: TLM Communication

**Q1: Why do we use TLM connections instead of direct object pointers (e.g., `scoreboard.write(item)`) in UVM?**
*Solution:* TLM promotes reusability and decoupling. If a monitor directly calls a method on a specific scoreboard instance, it becomes permanently tied to that scoreboard. With TLM, the monitor just broadcasts to a "port", not knowing or caring who (if anyone) is listening on the other end.

**Q2: What is the primary difference between a Port and an Export in UVM TLM?**
*Solution:* A Port *initiates* communication (it's the caller). An Export *provides the implementation* of the communication (it provides the function that gets called).

**Q3: If a Scoreboard declares a `uvm_analysis_imp`, what specific function MUST be defined within that Scoreboard class?**
*Solution:* It must define the `write()` function. E.g., `virtual function void write(transaction_type item);`

**Q4: In which UVM phase should TLM connections (e.g., `port.connect(export)`) be made?**
*Solution:* Connections must be made in the `connect_phase`.

**Q5: A `uvm_analysis_port` implements a 1-to-many broadcast pattern. Can a single port be connected to zero exports? Can it be connected to multiple exports?**
*Solution:* Yes to both. An analysis port can be connected to 0 exports (the `write()` call just returns immediately) or it can be connected to N exports (the `write()` call will be executed sequentially on all connected exports).