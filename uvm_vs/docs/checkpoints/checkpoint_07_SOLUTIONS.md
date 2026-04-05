# Checkpoint 7 Solutions: Config DB & Agent/Monitor Architecture

## Task 1: `uvm_config_db` Fundamentals

### Question 1: Fill in the missing arguments for `uvm_config_db::set`
```systemverilog
// Inside uvm_test build_phase:
uvm_config_db#(int)::set(this, "env.agent.driver", "max_retries", 5);
// OR
uvm_config_db#(int)::set(this, "*driver", "max_retries", 5);
```

### Question 2: Why check the return value of `get()`?
```systemverilog
if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
  `uvm_fatal("NOVIF", "Virtual interface not found!")
end
```
**Why:** If `get()` fails (returns 0), the `vif` handle remains null. The first time the component tries to use `vif.clk`, the simulation will crash with a Null Pointer Exception. It's much better to fail gracefully with a descriptive error message during the `build_phase`.

---

## Task 2: Active vs Passive Agents

### Question 3: Complete the table

| Feature | Active Agent | Passive Agent |
|---|---|---|
| Builds Monitor? | YES | YES |
| Builds Driver? | YES | NO |
| Builds Sequencer? | YES | NO |
| Connects Driver to Sequencer? | YES | NO |

### Question 4: Use Cases
**Answer:** When you are verifying a block that has an output interface acting as a master. The DUT itself drives the signals on that interface. You only need to *monitor* what the DUT is driving to check it against your scoreboard; you do not want to drive signals onto that bus yourself (which would cause a multiple-driver conflict).

---

## Task 3: Monitor implementation

### Question 5: Monitor Rules
Which of the following is **ALLOWED** in a `uvm_monitor`? (Select all that apply)
- ❌ A) `vif.valid <= 1'b1;` (Monitors must NEVER drive signals)
- ✅ B) `txn.data = vif.data;` (Reading from the interface is fine)
- ✅ C) `req = axi_seq_item::type_id::create("req");` (Creating objects is necessary)
- ❌ D) `seq_item_port.get_next_item(req);` (This is driver code)
- ✅ E) `ap.write(txn);` (Broadcasting via analysis port is correct)

### Challenge: Connect Phase

Write the exact line of code to connect a driver's `seq_item_port` to a sequencer's `seq_item_export` inside an agent's `connect_phase`.

**Correct Code:**
```systemverilog
driver.seq_item_port.connect(sequencer.seq_item_export);
```
