# Concept 05: TLM Communication (Transaction Level Modeling)

## What is TLM?

TLM (Transaction Level Modeling) is the standard mechanism in UVM for components to communicate with each other. Instead of toggling individual pins (which is slow and complex), components pass entire object-oriented transactions (`uvm_sequence_item`) to one another.

## Why Use TLM?

1.  **Abstraction:** Hides the complexity of pin-level signaling.
2.  **Decoupling:** Components don't need to know who is receiving their data, just that they are broadcasting it.
3.  **Flexibility:** You can easily add or remove components (like coverage collectors) without modifying the sender.

## Key TLM Components in UVM

### 1. Analysis Ports (`uvm_analysis_port`)
-   **Role:** The broadcaster (sender).
-   **Analogy:** A radio station broadcasting a signal.
-   **Usage:** Typically used in Monitors to send observed transactions to the rest of the testbench.
-   **Method:** `port.write(transaction_object)`
-   **Property:** Can have zero, one, or many receivers. It doesn't block the sender.

### 2. Analysis Exports (`uvm_analysis_export` / `uvm_analysis_imp`)
-   **Role:** The receiver.
-   **Analogy:** A radio antenna receiving a signal.
-   **Usage:** Used in Scoreboards or Coverage Collectors to receive transactions.
-   **Requirement:** An `imp` (implementation) must define the `write()` function that tells UVM what to do when a transaction arrives.

### 3. TLM Analysis FIFOs (`uvm_tlm_analysis_fifo`)
-   **Role:** A buffer that sits between a port and the final processing block.
-   **Why we need them:** Scoreboards often need to compare transactions from two different sources (e.g., Master and Slave). These transactions rarely arrive at the exact same simulation time. The FIFO holds the first transaction until the second one arrives.
-   **Built-in Export:** The FIFO has its own internal export called `analysis_export` that you connect to.
-   **Method:** `fifo.get(transaction_object)` - This is a blocking call. It will pause execution until an item is available in the FIFO.

## Typical TLM Flow (Monitor to Scoreboard)

```mermaid
graph LR
    subgraph Master Agent
        Monitor_A[Master Monitor] -->|ap.write()| Port_A((Analysis Port))
    end

    subgraph Scoreboard
        Export_A((Analysis Export)) -->|connect()| FIFO_A[TLM Analysis FIFO A]
    end

    Port_A -.->|connect() in Env| Export_A

    FIFO_A -->|fifo.get()| Check[Comparison Logic]
```

## How Connections are Made

Connections are ALWAYS made in the parent component's `connect_phase`. For example, connecting an agent's monitor to a scoreboard happens in the `env` class:

```systemverilog
function void connect_phase(uvm_phase phase);
  // Syntax: sender.port.connect(receiver.export);
  agent.monitor.ap.connect(scoreboard.master_export);
endfunction
```
