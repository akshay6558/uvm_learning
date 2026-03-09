# Checkpoint 3: Response Handling

## Task: When and why use `get_response()`?
we use get_response after the finish_item inside the sequence to caputure the item_done() from the driver and this required when the next sequence depends on the current output

### Scenario 1: AXI Write Response
In AXI protocol, write transactions return a response (OKAY, SLVERR, etc.)

**Question:** Do you need `get_response()` for simple write sequence?
- Your answer: we need because , in axi channel we have b channel which provide information about what happenend to the write transaction which provided in w channel 
- Reasoning: yes we want to capture bresp data sent by the slave to know what happened with write operation and alson when slaves send the read data we will get the rresp we also want to capture that in axi channel 

### Scenario 2: Dependent Reads
You need to:
1. Write data to address 0x1000
2. Read from 0x1000
3. Verify read data matches written data

**Question:** Where would you use `get_response()`?
Your code: 

```systemverilog
class dependent_rw_seq extends uvm_sequence#(axi_seq_item);
  
  virtual task body();
    axi_seq_item req, rsp;
    bit [31:0] written_data;
    
    // YOUR CODE HERE
    start_item(req);
    assert(req.randomize with { 
        if (write_enable ==1'b1)
        w_addr == 4'b1000;
        else 
        r_addr == 4'b1000;
    });
    finish_item(req);
    rsp=req;
    get_response(rsp);// to avoid the data curroption we copy the content of the req which we recieve from the driver to rsp inside the sequence 

    
    
  endtask
endclass
```

### Scenario 3: Pipelined Writes
You want to issue 10 write transactions back-to-back without waiting for responses.

**Question:** How do you handle responses?
- Option A: Use `get_response()` after all writes
- Option B: Use `get_response()` in parallel
- Option C: Don't use `get_response()`

Your answer with reasoning: i  prefer to go with option b , because when we sending data in burst mode or single transaction , if any transaction has eroor , if the data is interdependent , then the whole upcoming data will be waste just sake of one intermedite error data , so to avoid we need protocol may follow to send the immediate response and also , i prefer have get_response() in parllel to capture the bug , and decarese the simulation time.

### Challenge:
Implement a sequence that:
1. Issues 5 writes
2. Collects all 5 responses
3. Prints summary of responses

Your code:


pseudo lkind of code :
body();
req= axi_item::type_id::create("req");
rsp= axi_item::type_id::create("rsp");
repeat(5) begin
start_item(req);
assert(req.randomize() with {
    write_enable==1'b1;
});
finish_item(req);
rsp = req;
get_response(rsp);
end