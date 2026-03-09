# Checkpoint 2: Randomization Control

## Task: Create a sequence with weighted randomization

### Requirement:
Generate AXI transactions with:
- 70% writes
- 30% reads  
- All addresses must be 4-byte aligned

### Your Solution:

```systemverilog
class axi_weighted_seq extends uvm_sequence#(axi_seq_item);
  `uvm_object_utils(axi_weighted_seq)
  
  int num_trans = 100;
  
  function new(string name = "axi_weighted_seq");
    super.new(name);
  endfunction
  
  virtual task body();
    axi_seq_item req;
    
    // YOUR CODE HERE
    // Hint: Use dist constraint in randomize with {}
    for (int i =0 ; i<70;i++) begin 
    req = axi_seq_item::type_id::create("req");
    assert(req.randomise with {write_enable==1;
     addr[3:0] == 4'b0000; })

    end
    for (int i =0 ; i<30; i++) begin 
    req = axi_seq_item::type_id::create("req");
    assert(req.randomise with {write_enable==0;
     addr[3:0] == 4'b0000; })
    end
    
  endtask
  
endclass
```

### Questions:

1. **How do you implement 70/30 distribution?**
   - Answer: i don't know , first i will generate 70 write transaction and the 30 read transactions 

2. **How do you ensure 4-byte alignment?**
   - Answer: by assigning addr last for bits to 0 by forceing the randomization 

3. **What if you need 70% write BUT only to even addresses?**
   - Your code: we fix the las bit of add bit to 0 then all the address geenrated are even 

### Challenge:
Extend this to generate:
- 50% single-beat writes
- 30% burst writes (4 beats)
- 20% burst writes (8 beats)

Your solution:
i don't know 