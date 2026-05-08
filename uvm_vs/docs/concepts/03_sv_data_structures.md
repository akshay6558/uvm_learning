# Concept: SV Data Structures & Coverage

## Dynamic Arrays
Size is not known at compile time. It is set at runtime using `new[]`.

```systemverilog
int my_array[];           // Declaration
my_array = new[5];        // Allocation
my_array.delete();        // Deallocation
```

## Queues
First-In-First-Out (FIFO) structures, highly used in scoreboards and drivers.
They grow and shrink dynamically.

```systemverilog
int my_queue[$];          // Declaration
my_queue.push_back(5);    // Add to end
my_queue.push_front(1);   // Add to start
int val = my_queue.pop_front(); // Remove from start
```

## Associative Arrays
Used for modeling sparse memories (like an AXI Slave Memory).
Indexes can be of any data type.

```systemverilog
int mem[int];             // int index, int value
mem[32'hFFFF_0000] = 42;  // Write to specific address
if (mem.exists(addr))     // Check if address exists
```

---

## Assertions (SVA)
Assertions check if the design is behaving correctly by monitoring signals over time.

- **Immediate Assertions**: Evaluated like an `if` statement.
- **Concurrent Assertions**: Evaluated over clock cycles.

```systemverilog
// Concurrent Assertion Example:
// If request goes high, grant must go high 1-3 cycles later
property req_gnt_prop;
  @(posedge clk) req |-> ##[1:3] gnt;
endproperty
assert property (req_gnt_prop);
```

---

## Functional Coverage
Did we test everything we planned to test? We use Covergroups to track this.

```systemverilog
covergroup cg_axi @(posedge clk);
  // Track specific addresses accessed
  cp_addr: coverpoint req.addr {
    bins low_mem = {[0:1023]};
    bins mid_mem = {[1024:2047]};
  }

  // Track burst types
  cp_burst: coverpoint req.burst {
    bins fixed = {0};
    bins incr  = {1};
    bins wrap  = {2};
  }

  // Cross coverage: Track burst types per address range
  cross_addr_burst: cross cp_addr, cp_burst;
endgroup
```
