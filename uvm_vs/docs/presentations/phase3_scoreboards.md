---
marp: true
theme: default
paginate: true
header: 'Phase 3: Monitors & Scoreboards'
footer: 'UVM Learning Journey'
---

# UVM Phase 3
## Monitors and Scoreboards

Becoming a passive observer and rigorous checker.

---

# Why do we need Monitors?

- Drivers are **Active**: They wiggle pins and drive the bus.
- Monitors are **Passive**: They only *observe* pins.
- **Separation of Concerns:**
  - Drivers shouldn't be responsible for reporting what happened.
  - Monitors don't care *who* drove the bus, they just report the truth.

---

# Monitor Architecture

```mermaid
graph LR
    DUT[DUT Interface] -->|Observe| Monitor
    Monitor -->|Build| Tr[Transaction Object]
    Tr -->|Broadcast| AP((Analysis Port))

    style AP fill:#f9f,stroke:#333,stroke-width:2px
```

Monitors use `uvm_analysis_port` to broadcast to anyone who is listening.

---

# Analysis Ports (TLM)

- **1-to-N:** Can connect to 0, 1, or 50 listeners!
- **Non-blocking:** The Monitor doesn't wait for listeners to process data.
- **Write Method:** Listeners *must* implement a `write()` function.

```systemverilog
// In Monitor:
ap.write(tr);

// In Subscriber/Scoreboard:
virtual function void write(my_transaction t);
   // Do something with 't'
endfunction
```

---

# The Scoreboard

The brain of the testbench. It answers: *"Did the DUT do the right thing?"*

```mermaid
graph TD
    InMon[Input Monitor] -->|write_expected| SCBD{Scoreboard}
    OutMon[Output Monitor] -->|write_actual| SCBD

    SCBD -->|Predict| Q[(Expected Queue)]
    SCBD -->|Compare| Q

    SCBD -->|Match| Pass((Pass))
    SCBD -->|Mismatch| Fail((UVM_ERROR))
```

---

# Scoreboard Challenges

- **Timing:** Input arrives before Output. Need queues/FIFOs.
- **Multiple Ports:** Needs two distinct `write()` functions (expected vs actual).
  - Solved using `` `uvm_analysis_imp_decl `` macros!
- **Out of Order:** What if the DUT processes transactions out of order? Needs associative arrays instead of queues.

---

# Up Next: Hands-on Practice!

1. Build an `axi_monitor` that observes read/write handshakes.
2. Build an `axi_scoreboard` that verifies data integrity.
