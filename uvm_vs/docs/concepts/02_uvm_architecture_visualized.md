# UVM Architecture Visualized

This document provides visual aids to help understand key UVM components and their interactions.

## 1. Sequence - Sequencer - Driver Flow

This diagram illustrates how a transaction (Sequence Item) moves from a Sequence, through the Sequencer, and to the Driver.

```mermaid
sequenceDiagram
    participant Seq as uvm_sequence
    participant Seqr as uvm_sequencer
    participant Drv as uvm_driver
    participant DUT as DUT Interface

    Seq->>Seqr: start_item(req)
    Note over Seq,Seqr: Requests grant
    Seqr-->>Seq: grant
    Seq->>Seq: Randomize req
    Seq->>Seqr: finish_item(req)
    Seqr->>Drv: get_next_item(req)
    Note over Drv,DUT: Drive pins based on req
    Drv->>DUT: Drive signals
    Drv->>Seqr: item_done(rsp)
    Seqr-->>Seq: Response (optional)
```

## 2. uvm_config_db Architecture

The `uvm_config_db` is a typed configuration database. It acts like a global key-value store, but organized hierarchically by component paths.

```mermaid
graph TD
    A[Test: set(null, "*", "vif", axi_if)] --> B(uvm_config_db)
    C[Env: set(this, "agent*", "is_active", UVM_ACTIVE)] --> B
    B --> D[Agent: get(this, "", "is_active", is_active)]
    B --> E[Driver: get(this, "", "vif", vif)]
    B --> F[Monitor: get(this, "", "vif", vif)]
```

## 3. m_sequencer vs p_sequencer

When a sequence runs on a sequencer, it needs a handle to it.

*   `m_sequencer`: A generic `uvm_sequencer_base` handle. Available in every sequence.
*   `p_sequencer`: A specifically typed sequencer handle (e.g., `axi_sequencer`). Required if the sequence needs to access variables/functions specific to your custom sequencer.

```mermaid
classDiagram
    class uvm_sequence_base {
        +uvm_sequencer_base m_sequencer
    }
    class my_sequence {
        +axi_sequencer p_sequencer
        +body()
    }
    class uvm_sequencer_base {
    }
    class axi_sequencer {
        +int my_custom_config
    }

    uvm_sequence_base <|-- my_sequence
    uvm_sequencer_base <|-- axi_sequencer

    my_sequence --> axi_sequencer : p_sequencer (Cast via `uvm_declare_p_sequencer)
    my_sequence --> uvm_sequencer_base : m_sequencer
```

## 4. Virtual Sequence and Virtual Sequencer

A virtual sequence coordinates multiple lower-level sequences across different agents. It does *not* generate data items directly.

```mermaid
graph TD
    VS[Virtual Sequence] -->|Starts| S1[AXI Master Sequence]
    VS -->|Starts| S2[AXI Slave Sequence]
    S1 --> M_Seqr[Master Sequencer]
    S2 --> S_Seqr[Slave Sequencer]
    M_Seqr --> M_Drv[Master Driver]
    S_Seqr --> S_Drv[Slave Driver]

    subgraph AXI Master Agent
        M_Seqr
        M_Drv
    end

    subgraph AXI Slave Agent
        S_Seqr
        S_Drv
    end
```
