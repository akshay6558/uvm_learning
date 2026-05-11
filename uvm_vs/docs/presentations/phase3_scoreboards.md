---
marp: true
theme: default
class: lead
---

# Phase 3: Scoreboards and Predictors
## Mastering TLM and Verification Checking in UVM

---

# TLM Analysis Ports

Analysis Ports use a Publish/Subscribe design pattern.
They allow a single component to broadcast a transaction to 0, 1, or many listeners.

```mermaid
graph LR
    M[Monitor] -- "port.write()" --> P((Analysis Port))
    P --> |"write()"| E1[Predictor]
    P --> |"write()"| E2[Coverage Collector]
    P --> |"write()"| E3[Other Subscribers]
```

---

# The Predictor (Reference Model)

A Predictor observes stimulus, models the DUT, and outputs **Expected** results.

```mermaid
graph LR
    M[Monitor] -- "Actual Request" --> P[Predictor]
    P -- "Models Memory" --> P
    P -- "Expected Response" --> S[Scoreboard]
```

---

# The Scoreboard

The Scoreboard receives **Expected** data from the Predictor and **Actual** data from the Monitor. It compares them.

```mermaid
graph TD
    M[Monitor] -- "Actual Transaction" --> F1(act_fifo)
    P[Predictor] -- "Expected Transaction" --> F2(exp_fifo)
    F1 --> S[Scoreboard run_phase loop]
    F2 --> S
    S -- "compare()" --> R{Match?}
    R -- Yes --> PASS[UVM_INFO]
    R -- No --> FAIL[UVM_ERROR]
```

---

# Tying it all together in the Environment

```mermaid
graph TD
    subgraph Environment
        subgraph Agent
            D[Driver]
            M[Monitor]
        end
        P[Predictor]
        S[Scoreboard]

        M -- "item_collected_port" --> P
        M -- "item_collected_port" --> S
        P -- "pred_port" --> S
    end
```

---

# Goals for this Phase

1. Implement the Predictor's memory model logic.
2. Implement the Scoreboard's FIFO fetching and compare loop.
3. Wire the ports together in the Environment's `connect_phase`.
