# Concept 2: TLM and Analysis Ports

## What is TLM?
TLM stands for **Transaction Level Modeling**. It's the standard way UVM components communicate with each other. Instead of wiggling individual pins (like `clk`, `valid`, `data`), components pass entire transaction objects (like `axi_seq_item`) back and forth.

## The Observer Pattern: Analysis Ports
In UVM, monitors and scoreboards typically communicate using the **Observer Pattern** via Analysis Ports.

- **Publisher (Monitor):** Has a `uvm_analysis_port`. It broadcasts transactions to anyone listening. It doesn't care if 0, 1, or 100 components are listening.
- **Subscriber (Scoreboard/Coverage):** Has a `uvm_analysis_imp` (implementation). It registers with the port and receives transactions.

### Visualizing the Connection

```mermaid
graph LR
    subgraph Agent
        M[Monitor] -->|analysis_port.write()| P((Port))
    end

    P -.->|Connect in Env| I((Imp))

    subgraph Env
        I -->|calls write()| S[Scoreboard]
        I2((Imp)) -->|calls write()| C[Coverage Collector]
    end

    P -.->|Multicast| I2
```

## Implementing the Connection

### 1. In the Monitor (The Broadcaster)
```systemverilog
// 1. Declare the port
uvm_analysis_port#(my_transaction) ap;

// 2. Create it in build_phase
ap = new("ap", this);

// 3. Use it in run_phase
ap.write(trans);
```

### 2. In the Scoreboard (The Receiver)
```systemverilog
// 1. Declare the implementation port
uvm_analysis_imp#(my_transaction, my_scoreboard) item_export;

// 2. Create it in build_phase
item_export = new("item_export", this);

// 3. MUST implement the write() function
virtual function void write(my_transaction t);
  // Do something with 't'
endfunction
```

### 3. In the Environment (The Matchmaker)
The environment contains both the agent (which has the monitor) and the scoreboard. It connects them in the `connect_phase`.

```systemverilog
virtual function void connect_phase(uvm_phase phase);
  // monitor_port.connect(scoreboard_export)
  agent.monitor.ap.connect(scoreboard.item_export);
endfunction
```

## Key Rules of Analysis Ports:
1. `write()` is a **function**, not a task. It executes in 0 time and cannot block (no `#10` or `@(posedge clk)`).
2. The object passed in `write(trans)` is passed by **reference**. If the monitor changes `trans` after calling `write()`, the scoreboard sees the change!
   - *Best Practice:* Monitors often `clone()` the transaction before writing, or create a `new()` one for every capture.
