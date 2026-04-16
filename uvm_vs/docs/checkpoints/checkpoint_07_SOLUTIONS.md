# Checkpoint 07 Solutions: SystemVerilog Foundations

## Answer 1: Object Creation
Declaring a handle only creates a pointer in memory (initially `null`). Instantiating an object uses the `new()` constructor to actually allocate memory for the object's properties.
```systemverilog
Packet p;       // Handle declared, pointing to null.
p = new();      // Object instantiated in memory, handle now points to it.
```

## Answer 2: Shallow vs Deep Copy
In a shallow copy, only the *handle* to the `Header` object is copied. Therefore, both `p1` and `p2` point to the exact same `Header` object in memory.
This is bad in UVM because if you modify `p2`'s header before sending it to the driver, you accidentally modify `p1`'s header as well, destroying the historical record of the transaction (e.g., in a scoreboard or monitor).

## Answer 3: Polymorphism
The `speak()` function in the `Dog` class executes. Because `speak()` is declared as `virtual` in the base class, SystemVerilog looks at the *actual object type* currently pointed to by the handle (which is `Dog`), rather than the *type of the handle* itself (`Animal`).

## Answer 4: SVA Handshake
```systemverilog
property p_req_ack;
  @(posedge clk) REQ |-> ##[1:3] ACK;
endproperty
assert_req_ack: assert property(p_req_ack);
```

## Answer 5: Covergroups
Covergroups are typically instantiated in a **Monitor** or a dedicated **Subscriber/Coverage Collector** component connected to the Monitor's analysis port.
Why: The Monitor passively observes traffic on the bus. Coverage should be based on what *actually* happened on the bus, not what the Sequencer *intended* to generate.
