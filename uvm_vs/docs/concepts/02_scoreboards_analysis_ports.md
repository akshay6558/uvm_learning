# Concept 02: Scoreboards and Analysis Ports

## What is a Scoreboard?
A **Scoreboard** in UVM is responsible for end-to-end checking of the Design Under Test (DUT). It typically receives transactions from the input monitors (to predict expected behavior) and from output monitors (to collect actual behavior), and then compares them.

## TLM Analysis Ports
Transaction Level Modeling (TLM) is used to pass data between UVM components. For scoreboards and monitors, we specifically use **Analysis Ports**.

- **`uvm_analysis_port`**: Typically placed in a Monitor. It *broadcasts* transactions. It doesn't care if 0, 1, or 100 components are listening. It's a "fire and forget" mechanism.
- **`uvm_analysis_imp`**: Typically placed in a Scoreboard or Subscriber. It *receives* the broadcasted transactions. Any component with an `imp` must implement a `write()` function to handle the incoming transaction.

### Multi-Imp Scoreboards
When a scoreboard needs to receive transactions from multiple monitors (e.g., a Master Monitor and a Slave Monitor), it encounters a problem: both ports expect a function named `write()`. UVM solves this using macros like `uvm_analysis_imp_decl` to create unique suffixes (e.g., `write_master()`, `write_slave()`).

## Architecture Diagram

```mermaid
flowchart LR
    subgraph Agent
        M[Monitor\n(uvm_monitor)]
        P((ap\nuvm_analysis_port))
        M --> P
    end

    subgraph Environment
        S[Scoreboard\n(uvm_scoreboard)]
        I1((master_export\nuvm_analysis_imp))
        I2((slave_export\nuvm_analysis_imp))
        FIFO[TLM FIFO]

        P -. "ap.write(req)" .-> I1
        P -. "ap.write(req)" .-> I2
    end

    I1 --> |write_master()| S
    I2 --> |write_slave()| S
    S -.-> FIFO
```

## TLM FIFOs
Sometimes, transactions arrive faster than the scoreboard can process them, or we need to buffer expected transactions until the actual transaction arrives. **`uvm_tlm_analysis_fifo`** acts as a buffer.

- The Monitor's `ap` connects to the FIFO's `analysis_export`.
- The Scoreboard uses `get()` or `try_get()` from the FIFO when it's ready to process the data.

## Implementation Steps
1. **In the Monitor:** Declare and create a `uvm_analysis_port`. Call `ap.write(trans)` when a complete transaction is observed on the bus.
2. **In the Scoreboard:** Declare macros ``uvm_analysis_imp_decl(_master)` and ``uvm_analysis_imp_decl(_slave)`.
3. **In the Scoreboard:** Declare `uvm_analysis_imp_master` and `uvm_analysis_imp_slave` ports.
4. **In the Scoreboard:** Implement `write_master(trans)` and `write_slave(trans)`.
5. **In the Environment:** Connect the Monitor's `ap` to the Scoreboard's `imp` in the `connect_phase()`.