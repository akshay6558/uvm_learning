# Checkpoint 7: Config DB & Agent/Monitor Architecture

## Task 1: `uvm_config_db` Fundamentals

### Question 1: Fill in the missing arguments for `uvm_config_db::set`

You want to pass an integer `max_retries` with a value of `5` from the `uvm_test` to the `axi_driver`.
Assume the test is at `uvm_test_top` and the driver is at `uvm_test_top.env.agent.driver`.

```systemverilog
// Inside uvm_test build_phase:
uvm_config_db#(?)::set(?, "?", "?", ?);
```
**Your Answer:**

### Question 2: Why check the return value of `get()`?
```systemverilog
if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
  // What should go here and why?
end
```
**Your Answer:**

---

## Task 2: Active vs Passive Agents

### Question 3: Complete the table

| Feature | Active Agent | Passive Agent |
|---|---|---|
| Builds Monitor? | ? | ? |
| Builds Driver? | ? | ? |
| Builds Sequencer? | ? | ? |
| Connects Driver to Sequencer? | ? | ? |

### Question 4: Use Cases
Give an example scenario where you would instantiate an agent in `UVM_PASSIVE` mode.

**Your Answer:**

---

## Task 3: Monitor implementation

### Question 5: Monitor Rules
Which of the following is **ALLOWED** in a `uvm_monitor`? (Select all that apply)
A) `vif.valid <= 1'b1;`
B) `txn.data = vif.data;`
C) `req = axi_seq_item::type_id::create("req");`
D) `seq_item_port.get_next_item(req);`
E) `ap.write(txn);`

**Your Answer:**

### Challenge: Connect Phase

Write the exact line of code to connect a driver's `seq_item_port` to a sequencer's `seq_item_export` inside an agent's `connect_phase`.

**Your Code:**
```systemverilog
// Inside agent's connect_phase:

```
