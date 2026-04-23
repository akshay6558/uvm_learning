# Concept 2: Monitor Implementation

## What is a Monitor?

A monitor is a passive UVM component (`uvm_monitor`) responsible for observing pin-level activity on an interface, converting it into transaction-level objects, and broadcasting these objects to other components.

### Key Characteristics:
1. **Passive:** It NEVER drives signals on the interface. It only reads them.
2. **Translates:** It acts as the reverse of a driver, translating pin wiggles back into sequences of `uvm_sequence_item`s.
3. **Broadcasts:** It uses `uvm_analysis_port`s to send recognized transactions out to the rest of the testbench (e.g., scoreboards, coverage collectors).
4. **Persistent:** It runs continuously throughout the test, typically in a `forever` loop inside the `run_phase`.

## Anatomy of a Monitor

### 1. The Virtual Interface
The monitor needs a handle to the virtual interface to sample the signals.

```systemverilog
virtual axi_if vif;
```

### 2. The Analysis Port
The primary output mechanism for a monitor. It allows zero or more connected components to receive the transaction.

```systemverilog
uvm_analysis_port #(axi_seq_item) ap;
```

### 3. Build Phase
Must create the analysis port and get the virtual interface from the configuration database.

```systemverilog
function void build_phase(uvm_phase phase);
  super.build_phase(phase);
  ap = new("ap", this);
  if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
    `uvm_fatal("NOVIF", "Virtual interface not found in config db")
endfunction
```

### 4. Run Phase
The core logic resides here. It usually involves waiting for clock edges, identifying start conditions, capturing data during handshakes, and writing to the port.

```systemverilog
task run_phase(uvm_phase phase);
  axi_seq_item item;
  forever begin
    // 1. Wait for transaction start condition
    // 2. Create a new transaction object
    item = axi_seq_item::type_id::create("item");
    // 3. Sample signals during the handshake
    // ... logic to capture addr, data, control ...
    // 4. Broadcast the completed transaction
    ap.write(item);
  end
endtask
```

## Protocol Specifics (AXI Example)

Monitoring AXI requires tracking the independent channels. A simple monitor might observe the write address, write data, and write response channels simultaneously or sequentially depending on the complexity of the traffic.

**Key Rule:** Sample data precisely at the protocol's defined sampling point. For AXI, this is at the clock edge where both `VALID` and `READY` are high.

```systemverilog
// Example of sampling an AXI write handshake
@(posedge vif.clk iff (vif.awvalid && vif.awready));
item.addr = vif.awaddr;
```

## Monitor vs. Driver

| Feature | Driver (`uvm_driver`) | Monitor (`uvm_monitor`) |
| :--- | :--- | :--- |
| **Action** | Drives pins (Active) | Reads pins (Passive) |
| **Input** | `seq_item_port.get_next_item()` | Virtual interface signals |
| **Output** | Virtual interface signals | `uvm_analysis_port.write()` |
| **Dependency** | Needs a sequencer | Independent observer |
