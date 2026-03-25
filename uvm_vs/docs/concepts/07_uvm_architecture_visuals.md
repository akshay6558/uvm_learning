# UVM Architecture Visualizations

Understanding UVM requires visualizing how its various components interact. This document provides visual models of key UVM architectures.

## 1. UVM Config DB (`uvm_config_db`)

The `uvm_config_db` is a typed repository used to share configuration information (integers, strings, objects, virtual interfaces) across the UVM hierarchy without having to pass them explicitly through component constructors.

It works on a "set" and "get" mechanism, organized by hierarchy path.

```mermaid
graph TD
    subgraph uvm_config_db
        DB_VIF["Virtual Interface (Key: 'vif')"]
        DB_CFG["Config Object (Key: 'cfg')"]
    end

    Test["uvm_test (top.env.*)"]
    Env["uvm_env (top.env.agent.*)"]
    Agent["uvm_agent"]
    Driver["uvm_driver"]

    %% Sets
    Test -- "set(..., 'vif')" --> DB_VIF
    Env -- "set(..., 'cfg')" --> DB_CFG

    %% Gets
    Driver -- "get(..., 'vif')" --> DB_VIF
    Agent -- "get(..., 'cfg')" --> DB_CFG

    style DB_VIF fill:#f9f,stroke:#333,stroke-width:2px
    style DB_CFG fill:#f9f,stroke:#333,stroke-width:2px
```

## 2. Driver - Sequencer Handshake

The fundamental mechanism for generating traffic in UVM is the handshake between a Sequence (running on a Sequencer) and a Driver.

```mermaid
sequenceDiagram
    participant Seq as Sequence
    participant Seqr as Sequencer
    participant Drv as Driver

    Note over Seq,Drv: Transaction Generation Cycle
    Seq->>Seqr: start_item(req)
    Note right of Seqr: Waits for Driver to be ready
    Drv->>Seqr: get_next_item()
    Note right of Seqr: Sequencer grants request
    Seqr-->>Seq: (returns from start_item)
    Note left of Seq: Randomize req data here
    Seq->>Seqr: finish_item(req)
    Seqr-->>Drv: (returns req to driver)
    Note right of Drv: Driver wiggles pins on Interface
    Drv->>Seqr: item_done()
    Seqr-->>Seq: (returns from finish_item)
```

## 3. Virtual Sequences

A Virtual Sequence coordinates multiple underlying sequences running on different sequencers. It does not generate transactions itself; it only controls other sequences.

```mermaid
graph TD
    VS[Virtual Sequence]

    subgraph Sequencers
        S1[AXI Master Sequencer]
        S2[AXI Slave Sequencer]
        S3[Interrupt Sequencer]
    end

    VS -- "start(axi_master_seq)" --> S1
    VS -- "start(axi_slave_seq)" --> S2
    VS -- "start(intr_seq)" --> S3

    style VS fill:#bbf,stroke:#333,stroke-width:2px
```

## 4. `m_sequencer` vs `p_sequencer`

When a sequence runs, it needs access to configuration data or resources available on the sequencer it is running on.

-   **`m_sequencer`**: A default, base-class (`uvm_sequencer_base`) handle that every sequence has, pointing to the sequencer it's running on. You must cast it to access custom properties.
-   **`p_sequencer`**: A specifically typed handle created by the `uvm_declare_p_sequencer(TYPE)` macro. It allows direct access to the sequencer's custom properties without casting.

```mermaid
classDiagram
    class uvm_sequence {
        +uvm_sequencer_base m_sequencer
    }
    class my_custom_sequence {
        +my_custom_sequencer p_sequencer
        +task body()
    }
    class uvm_sequencer_base {
    }
    class my_custom_sequencer {
        +int some_config_value
    }

    uvm_sequence <|-- my_custom_sequence
    uvm_sequencer_base <|-- my_custom_sequencer

    my_custom_sequence ..> my_custom_sequencer : p_sequencer points here
    uvm_sequence ..> uvm_sequencer_base : m_sequencer points here
```
