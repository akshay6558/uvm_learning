# Concept 4: Response Handling

## The Need for Responses

Transactions are not always one-way. A master might send an address to a slave to read data. The read data is a "response" from the slave that needs to be sent back to the master sequence.

## Mechanisms for Responses:

There are two primary ways to handle responses in UVM:

### 1. Using `item_done(rsp)`
The driver modifies the existing `req` object (or creates a new `rsp` object) and passes it back via `item_done()`.
```systemverilog
// In Driver:
req.rdata = vif.rdata;
seq_item_port.item_done(req); // or item_done(rsp)

// In Sequence:
start_item(req);
finish_item(req);
get_response(rsp); // Blocks until driver calls item_done(rsp)
```

### 2. Using `put_response(rsp)` (for Pipelined/Out-of-Order)
If the protocol allows responses to come back much later or out-of-order, the driver can decouple the response from the request completion.
```systemverilog
// In Driver:
seq_item_port.get_next_item(req);
// ... handle request phase ...
seq_item_port.item_done(); // Finish request immediately

// ... later, when response is ready ...
seq_item_port.put_response(rsp);

// In Sequence:
start_item(req);
finish_item(req);
get_response(rsp); // Can wait for it later
```

## Matching Requests and Responses

UVM sequence items have `set_id_info()` methods. When returning a response object (that is not the same object as the request), it's important to set its ID so the sequencer knows which sequence should receive the response.
```systemverilog
rsp.set_id_info(req);
```

## Notes Section:

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
