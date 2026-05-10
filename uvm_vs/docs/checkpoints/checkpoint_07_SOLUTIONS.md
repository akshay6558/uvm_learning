# Checkpoint 7 Solutions: TLM Communication

1. **What is the primary difference between a `uvm_analysis_port` and a `uvm_analysis_export`?**
   - **Port:** Used by the *sender* to broadcast transactions (one-to-many).
   - **Export:** Used by the *receiver* to accept transactions.

2. **In which UVM phase should TLM port connections be made?**
   - Connections must be made in the `connect_phase`.

3. **What is the standard name of the function that is automatically called in a receiver when a broadcaster uses `ap.write(txn)`?**
   - The function is named `write(transaction_type t)`.

4. **If a monitor broadcasts a transaction but no scoreboard is connected, will the simulation crash? Why or why not?**
   - No, it will not crash. An analysis port allows broadcasting to zero, one, or many subscribers. If zero are connected, the transaction is simply dropped safely.
