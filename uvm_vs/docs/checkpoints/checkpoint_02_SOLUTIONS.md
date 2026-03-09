# Checkpoint 2: SOLUTIONS - Randomization Control

## ❌ Issues in Your Solution

### Your Code:
```systemverilog
// WRONG APPROACH - Not using weighted randomization!
for (int i = 0; i < 70; i++) begin 
  req = axi_seq_item::type_id::create("req");
  assert(req.randomise with {write_enable == 1;    // Typo: randomise
                            addr[3:0] == 4'b0000;}) // Wrong: should be addr[1:0]
  // MISSING: start_item(), finish_item()
end
```

### Problems:
1. ❌ **Not weighted randomization** - You generate 70 writes, then 30 reads (not random!)
2. ❌ **Typo:** `randomise` → `randomize`
3. ❌ **4-byte alignment wrong:** `addr[3:0] == 4'b0000` → Should be `addr[1:0] == 2'b00`
4. ❌ **Missing handshake:** No `start_item()` / `finish_item()`

---

## ✅ CORRECT Solution

```systemverilog
class axi_weighted_seq extends uvm_sequence#(axi_seq_item);
  `uvm_object_utils(axi_weighted_seq)
  
  int num_trans = 100;
  
  function new(string name = "axi_weighted_seq");
    super.new(name);
  endfunction
  
  virtual task body();
    axi_seq_item req;
    
    repeat(num_trans) begin
      req = axi_seq_item::type_id::create("req");
      start_item(req);
      
      // Method 1: Using dist constraint (BEST for weighted randomization)
      assert(req.randomize() with {
        write_enable dist {1 := 70, 0 := 30};  // 70% write, 30% read
        addr[1:0] == 2'b00;                     // 4-byte aligned
      })
      else `uvm_error(get_type_name(), "Randomization failed")
      
      finish_item(req);
      
      `uvm_info(get_type_name(), 
                $sformatf("Generated %s transaction: addr=0x%0h", 
                          req.write_enable ? "WRITE" : "READ", req.addr), 
                UVM_MEDIUM)
    end
  endtask
  
endclass
```

---

## 📚 Understanding `dist` Constraint

### Syntax:
```systemverilog
variable dist {value1 := weight1, value2 := weight2, ...};
```

### `:=` vs `:/` Operators:

```systemverilog
// := operator (value gets weight)
write_enable dist {1 := 70, 0 := 30};
// Meaning: 
//   write_enable=1 appears 70/(70+30) = 70% of time
//   write_enable=0 appears 30/(70+30) = 30% of time

// :/ operator (each item in range gets weight)
addr dist {[0:9] :/ 50, [10:19] :/ 50};
// Meaning:
//   Each value 0-9 gets weight 50 (total 10*50 = 500)
//   Each value 10-19 gets weight 50 (total 10*50 = 500)
//   So addresses 0-9 and 10-19 have equal probability
```

---

## ✅ Question Answers

### 1. How do you implement 70/30 distribution?

**Your Answer:** "i don't know, first i will generate 70 write transaction and the 30 read transactions"
- ❌ **WRONG** - That's not weighted randomization!

**Correct Answer:**
```systemverilog
// Method 1: dist constraint (BEST)
req.randomize() with {write_enable dist {1 := 70, 0 := 30};}

// Method 2: randcase (Alternative)
randcase
  70: req.write_enable = 1;
  30: req.write_enable = 0;
endcase

// Method 3: Using randc and modulo (Advanced)
int trans_type;
req.randomize() with {
  trans_type inside {[0:99]};
  write_enable == (trans_type < 70);
}
```

### 2. How do you ensure 4-byte alignment?

**Your Answer:** "by assigning addr last four bits to 0"
- ⚠️ **PARTIALLY WRONG** - Last FOUR bits is 16-byte alignment!

**Correct Answer:**
```systemverilog
// 4-byte alignment means address divisible by 4
// Address bits [1:0] must be 00

req.randomize() with {
  addr[1:0] == 2'b00;  // 4-byte aligned
}

// Examples:
// 0x0000 → 4-byte aligned ✓
// 0x0004 → 4-byte aligned ✓
// 0x0008 → 4-byte aligned ✓
// 0x0002 → NOT 4-byte aligned ✗

// Different alignments:
addr[0] == 1'b0;       // 2-byte alignment
addr[1:0] == 2'b00;    // 4-byte alignment
addr[2:0] == 3'b000;   // 8-byte alignment
addr[3:0] == 4'b0000;  // 16-byte alignment
```

### 3. What if you need 70% write BUT only to even addresses?

**Your Answer:** "we fix the las bit of add bit to 0"
- ✅ **CORRECT!** Even address = `addr[0] == 0`

**Correct Code:**
```systemverilog
req.randomize() with {
  write_enable dist {1 := 70, 0 := 30};
  if (write_enable == 1) {
    addr[0] == 1'b0;  // Even addresses for writes
  }
}
```

---

## 🎯 Challenge Solution

**Task:** Generate:
- 50% single-beat writes (burst_length = 1)
- 30% burst writes (4 beats)
- 20% burst writes (8 beats)

```systemverilog
class axi_burst_seq extends uvm_sequence#(axi_seq_item);
  `uvm_object_utils(axi_burst_seq)
  
  int num_trans = 100;
  
  function new(string name = "axi_burst_seq");
    super.new(name);
  endfunction
  
  virtual task body();
    axi_seq_item req;
    
    repeat(num_trans) begin
      req = axi_seq_item::type_id::create("req");
      start_item(req);
      
      assert(req.randomize() with {
        write_enable == 1;  // Only writes
        
        // Weighted burst length distribution
        burst_length dist {
          1  := 50,  // 50% single-beat
          4  := 30,  // 30% 4-beat burst
          8  := 20   // 20% 8-beat burst
        };
        
        addr[1:0] == 2'b00;  // 4-byte aligned
      })
      else `uvm_error(get_type_name(), "Randomization failed")
      
      finish_item(req);
      
      `uvm_info(get_type_name(), 
                $sformatf("Generated burst write: addr=0x%0h, len=%0d", 
                          req.addr, req.burst_length), 
                UVM_MEDIUM)
    end
  endtask
  
endclass
```

---

## 📊 Randomization Verification

### How to verify your distribution is working?

```systemverilog
class axi_weighted_seq extends uvm_sequence#(axi_seq_item);
  // ... existing code ...
  
  // Add counters
  int write_count = 0;
  int read_count = 0;
  
  virtual task body();
    axi_seq_item req;
    
    repeat(num_trans) begin
      req = axi_seq_item::type_id::create("req");
      start_item(req);
      
      assert(req.randomize() with {
        write_enable dist {1 := 70, 0 := 30};
        addr[1:0] == 2'b00;
      })
      else `uvm_error(get_type_name(), "Randomization failed")
      
      finish_item(req);
      
      // Track statistics
      if (req.write_enable) write_count++;
      else read_count++;
    end
  endtask
  
  virtual task post_body();
    super.post_body();
    `uvm_info(get_type_name(), 
              $sformatf("Statistics: Writes=%0d (%.1f%%), Reads=%0d (%.1f%%)", 
                        write_count, (write_count * 100.0) / num_trans,
                        read_count, (read_count * 100.0) / num_trans), 
              UVM_LOW)
  endtask
  
endclass
```

---

## 🎓 Advanced Randomization Techniques

### 1. Multiple Constraints with Conditions
```systemverilog
req.randomize() with {
  write_enable dist {1 := 70, 0 := 30};
  
  if (write_enable == 1) {
    addr inside {[32'h0000:32'h0FFF]};      // Writes to low memory
    burst_length dist {1 := 60, 4 := 40};    // Mostly single-beat
  } else {
    addr inside {[32'h1000:32'h1FFF]};      // Reads from high memory
    burst_length == 1;                       // Always single-beat
  }
  
  addr[1:0] == 2'b00;  // Always 4-byte aligned
}
```

### 2. Using randcase for Complex Scenarios
```systemverilog
repeat(num_trans) begin
  req = axi_seq_item::type_id::create("req");
  start_item(req);
  
  randcase
    50: begin  // 50% - Single writes
      assert(req.randomize() with {
        write_enable == 1;
        burst_length == 1;
      })
    end
    30: begin  // 30% - Burst writes
      assert(req.randomize() with {
        write_enable == 1;
        burst_length == 4;
      })
    end
    20: begin  // 20% - Reads
      assert(req.randomize() with {
        write_enable == 0;
        burst_length == 1;
      })
    end
  endcase
  
  finish_item(req);
end
```

### 3. Pre-randomize / Post-randomize Hooks
```systemverilog
// Inside axi_seq_item class:
function void pre_randomize();
  super.pre_randomize();
  `uvm_info("SEQ_ITEM", "About to randomize", UVM_HIGH)
endfunction

function void post_randomize();
  super.post_randomize();
  `uvm_info("SEQ_ITEM", 
            $sformatf("Randomized: addr=0x%0h, data=0x%0h", addr, data), 
            UVM_HIGH)
endfunction
```

---

## 🔑 Key Takeaways

1. **Always use `dist` for weighted randomization**, not separate loops
2. **4-byte alignment = `addr[1:0] == 2'b00`**, not `addr[3:0]`
3. **Always include `start_item()` and `finish_item()`** in sequences
4. **Verify distribution** by adding counters and statistics
5. **Use `if` conditions inside constraints** for complex scenarios
