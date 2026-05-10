---
marp: true
theme: default
paginate: true
header: 'Phase 3: UVM Scoreboards & TLM'
footer: 'UVM Learning Journey'
---

# UVM Phase 3: TLM and Scoreboards

Understanding how verification components communicate.

---

## The Big Picture

In UVM, components do not drive physical signals to talk to each other.
They pass **Transactions** (objects) using **TLM Ports**.

```mermaid
graph LR
    Monitor(Monitor) -- Analysis Port --> SCB(Scoreboard)
    RefModel(Reference Model) -- Analysis Port --> SCB
```

---

## Monitor's Job

1. Passively observe physical bus signals (`vif`).
2. Convert toggling bits into an `axi_seq_item`.
3. **Broadcast** the item to anyone listening.

### Key Mechanism:
`uvm_analysis_port #(txn) ap;`
`ap.write(sampled_txn);`

---

## Scoreboard's Job

1. Receive "Expected" transactions (from reference model/predictor).
2. Receive "Actual" transactions (from monitor).
3. Compare the two!

### Key Mechanism:
`uvm_analysis_imp_actual #(txn, my_scoreboard) act_export;`
Requires `virtual function void write_actual(txn t)`

---

## TLM Implementation Trick

Because a component can normally only have one `write()` method, we use macros to create distinct names.

```systemverilog
`uvm_analysis_imp_decl(_expected)
`uvm_analysis_imp_decl(_actual)
```

This allows our Scoreboard to have both `write_expected()` and `write_actual()`.

---

## Checkpoint Goals for Phase 3

- Implement `axi_monitor` (observe and broadcast).
- Implement `axi_scoreboard` (receive and compare).
- Link them together in the Agent/Env `connect_phase`.

**Let's build!**
