# Concept 5: Scoreboard Basics & Data Verification

## What is a Scoreboard?

A Scoreboard (`uvm_scoreboard`) is a verification component that checks if the DUT (Design Under Test) is behaving correctly. It does this by observing the inputs to the DUT, predicting what the outputs *should* be, and comparing those predictions against the actual outputs from the DUT.

### The Role of the Scoreboard:
1. **Receive Inputs:** Get transactions sent *to* the DUT (via Master Monitor).
2. **Predict (Reference Model):** Update an internal mathematical/logical model of the DUT state.
3. **Receive Outputs:** Get transactions coming *from* the DUT (via Slave Monitor).
4. **Compare:** Check if the actual outputs match the expected outputs from the reference model.

## 📡 How does data get to the Scoreboard? (TLM)

UVM uses **Transaction Level Modeling (TLM)** to pass data between components without them needing to know about each other's hierarchy.

We use **Analysis Ports**:
- **Broadcaster (`uvm_analysis_port`)**: Like a radio station. The Monitor broadcasts transactions.
- **Receiver (`uvm_analysis_export`)**: Like a radio antenna. The Scoreboard listens for transactions.

```mermaid
graph LR
    subgraph Master Agent
        MM[Master Monitor]
    end

    subgraph Slave Agent
        SM[Slave Monitor]
    end

    subgraph Scoreboard
        RM[(Reference Model\nAssociative Array)]
        COMP[Comparator]
        MFIFO[Master FIFO]
        SFIFO[Slave FIFO]
    end

    MM -- uvm_analysis_port\naxi_seq_item --> MFIFO
    SM -- uvm_analysis_port\naxi_slave_seq_item --> SFIFO

    MFIFO -- write() updates --> RM
    MFIFO -- read requests --> COMP
    SFIFO -- read responses --> COMP
    RM -- expected data --> COMP

    COMP --> PASS/FAIL[PASS/FAIL Result]

    classDef monitor fill:#e1f5fe,stroke:#0288d1,stroke-width:2px;
    classDef scoreboard fill:#fff3e0,stroke:#f57c00,stroke-width:2px;
    class MM,SM monitor;
    class RM,COMP,MFIFO,SFIFO scoreboard;
```

### Why use `uvm_tlm_analysis_fifo`?
In standard UVM, an analysis export connects directly to a `write()` function. However, if a scoreboard receives data from *multiple* monitors, you can't have two functions named `write()`.
A `uvm_tlm_analysis_fifo` provides a built-in export and buffers incoming items. The scoreboard can then run multiple background threads (using `fork/join`) that independently `get()` from these FIFOs.

## 🧠 The Reference Model

The reference model is the "brain" of the scoreboard. For an AXI memory interconnect, the reference model is typically an **associative array**.

### Associative Arrays in SystemVerilog
An associative array allows you to use sparse memory addresses as the index, which is perfect for a 32-bit memory space where you don't want to allocate 4GB of RAM in your simulation.

```systemverilog
// Syntax: data_type array_name [index_type];
bit [31:0] ref_memory [bit[31:0]];

// Writing:
ref_memory[32'h1000] = 32'hDEADBEEF;

// Checking if an address was ever written:
if (ref_memory.exists(32'h1000)) begin ... end
```

## 🔄 Handling Asynchronous Traffic (Queues)

In AXI, read requests and read responses are decoupled. A master asks to read address `A`, and later, the slave returns the data for `A`.
The scoreboard needs to remember what was requested. We use a **Queue**.

```systemverilog
bit [31:0] pending_reads[$]; // A queue of 32-bit addresses

// Master requests a read:
pending_reads.push_back(master_req.addr);

// Slave responds with data:
bit [31:0] addr_we_were_waiting_for = pending_reads.pop_front();
```

## ⚖️ The Comparison

When the scoreboard pops a response from the slave FIFO, it looks up the expected address in the `pending_reads` queue, gets the expected data from the `ref_memory`, and compares:

```systemverilog
if (actual_data !== expected_data) begin
  `uvm_error("SCB", "Mismatch!")
end
```

## 📝 Key Takeaways
1. Monitors *broadcast* via `uvm_analysis_port`.
2. Scoreboards *receive* via `uvm_tlm_analysis_fifo`.
3. The environment connects them in `connect_phase`.
4. Use associative arrays for memory models.
5. Use queues to track pending, out-of-order, or decoupled transactions.
