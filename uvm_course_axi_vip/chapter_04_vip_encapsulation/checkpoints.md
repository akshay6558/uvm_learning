# Chapter 4 Checkpoints: VIP Encapsulation & Configuration

## Questions

### Q1: The Verification IP (VIP)
What is a Verification IP (VIP)? Why is it important to encapsulate your Sequences, Drivers, and Monitors into a reusable Agent rather than just instantiating them directly in your Testbench?

Your Answer:
[Write answer here]

---

### Q2: Configuration Objects
Why do we create a dedicated Configuration Object (e.g., `axi_agent_config`) extending `uvm_object` instead of just passing a dozen different parameters directly to the Agent?

Your Answer:
[Write answer here]

---

### Q3: `uvm_config_db`
What is the `uvm_config_db`, and how does it solve the problem of passing configuration data from a high-level Test directly to a low-level Driver?

Your Answer:
[Write answer here]

---

### Q4: Active vs. Passive Agents
If you configure an Agent to be `UVM_PASSIVE`, what components does the Agent skip building? Why would you want to do this?

Your Answer:
[Write answer here]

---

### Q5: Dynamic Configuration
If you have a large SoC with an AXI interface, can you use your reusable AXI Agent to verify it? How would you configure the Agent if the RTL is already driving the bus?

Your Answer:
[Write answer here]