---
marp: true
theme: default
paginate: true
---

# SystemVerilog to UVM: Visual Guide
## Core Concepts & Architectures

---

# 1. SystemVerilog Data Structures
Visualizing Dynamic vs. Associative Arrays

```mermaid
graph LR
    subgraph Dynamic Array
    D0[0: Data A] --> D1[1: Data B] --> D2[2: Data C] --> D3[3: Data D]
    end

    subgraph Associative Array
    A100[Key: 100 \n Data X]
    A500[Key: 500 \n Data Y]
    A1024[Key: 1024 \n Data Z]
    end
```
*Note: Dynamic arrays are contiguous and zero-indexed. Associative arrays are sparse and indexed by any data type.*

---

# 2. Shallow vs Deep Copy

```mermaid
graph TD
    subgraph Shallow Copy
    P1[Packet 1 \n id=1] --> H1[Header Object]
    P2[Packet 2 \n id=1] -. Shared Handle .-> H1
    end

    subgraph Deep Copy
    P3[Packet 3 \n id=1] --> H3[Header Object 1]
    P4[Packet 4 \n id=1] --> H4[New Header Object]
    end
```

---

# 3. UVM Sequence Flow
Transaction lifecycle from Sequence to Driver

```mermaid
sequenceDiagram
    participant Seq as Sequence
    participant Seqr as Sequencer
    participant Drv as Driver

    Seq->>Seqr: start_item(req)
    Seqr-->>Seq: grant
    Note over Seq: Randomize req
    Seq->>Seqr: finish_item(req)
    Seqr->>Drv: send req to driver
    Note over Drv: Drive to DUT
    Drv-->>Seqr: item_done()
    Seqr-->>Seq: return from finish_item
```

---

# 4. Monitor & Agent Architecture

```mermaid
graph TD
    subgraph Agent
        direction TB
        S[Sequencer] -->|TLM Port| D[Driver]
        M[Monitor]
    end

    D -->|Virtual Interface| DUT
    DUT -->|Virtual Interface| M

    M -->|TLM Analysis Port| Cov[Coverage]
    M -->|TLM Analysis Port| SB[Scoreboard]
```

---

# 5. UVM Config_db Mechanism

```mermaid
graph BT
    subgraph Testbench Hierarchy
        Env[Environment]
        Agent[Agent]
        Driver[Driver]

        Driver -->|get()| Agent
        Agent -->|get()| Env
    end

    DB[(uvm_config_db)]

    Test[Test] -->|set(vif)| DB
    DB -.->|vif| Driver
```

---

# 6. Virtual Sequences (m_seqr vs p_seqr)

```mermaid
graph TD
    subgraph Virtual Sequence
        VSEQ[Virtual Sequence]
    end

    subgraph Virtual Sequencer
        VSEQR[Virtual Sequencer \n m_sequencer]
        VSEQR -->|handle| A_SEQR
        VSEQR -->|handle| B_SEQR
    end

    VSEQ -.->|p_sequencer \n casted m_sequencer| VSEQR

    VSEQ -->|starts seq on| A_SEQR[Agent A Sequencer]
    VSEQ -->|starts seq on| B_SEQR[Agent B Sequencer]
```
