# 04. SystemVerilog Assertions & Coverage

Verification has two main pillars: generating stimulus and checking correctness. Assertions handle checking, while coverage measures how much of the design was exercised.

## 🛡️ Assertions (SVA)

Assertions formally specify expected behavior. If the behavior is violated, the assertion fails.

### 1. Immediate Assertions
Checked instantly in zero time, typically placed inside procedural blocks (like `always` or `initial`).
```systemverilog
always_comb begin
  assert (grant_signals !== 'X) else $error("Grant is unknown!");
end
```

### 2. Concurrent Assertions
Checked over time using clock cycles. They observe sequences of events.
```systemverilog
property req_ack_prop;
  @(posedge clk) req |=> ##[1:5] ack; // If req, ack must arrive 1 to 5 cycles later
endproperty
assert property (req_ack_prop);
```

## 🎯 Functional Coverage

Coverage tracks which features, scenarios, and combinations have been tested.

### 1. Covergroups
The container for coverage definitions. Usually defined inside a class and instantiated.

### 2. Coverpoints & Bins
A `coverpoint` targets a specific variable. `bins` define specific values or ranges of that variable to track.
```systemverilog
covergroup cg_axi_addr;
  coverpoint addr {
    bins low  = {[0:8'h3F]};
    bins high = {[8'hC0:8'hFF]};
  }
endgroup
```

### 3. Cross Coverage
Measures the occurrence of combinations of different coverpoints.
```systemverilog
covergroup cg_axi_transfer;
  cp_type: coverpoint trans_type;
  cp_resp: coverpoint response;
  cross cp_type, cp_resp; // Tracks combinations like (Write + OKAY), (Read + ERROR)
endgroup
```

## 📊 Transaction & Coverage Flow

```mermaid
sequenceDiagram
    participant Generator
    participant DUT
    participant Monitor
    participant Checker
    participant CoverageCollector

    Generator->>DUT: Drive Stimulus (Req)
    DUT->>Monitor: Capture Activity
    Monitor->>Checker: Send Transaction
    Monitor->>CoverageCollector: Send Transaction

    rect rgb(200, 220, 240)
        Note over Checker: SVA Checks Timing<br/>(e.g., Req -> Ack)
    end

    rect rgb(220, 240, 200)
        Note over CoverageCollector: Sample Covergroups<br/>(e.g., Addr ranges hit)
    end
```
