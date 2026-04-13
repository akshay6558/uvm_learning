# Checkpoint 7 Solutions: Sequencer Architecture

## Task 1: Sequencer Fundamentals

### Question 1: What is the primary role of a sequencer?
**Answer:** It acts as an arbitrator and router between sequences and drivers. It queues up transactions from one or more sequences and provides them to the driver when the driver requests them.

### Question 2: Is `uvm_sequencer` a `uvm_object` or `uvm_component`? Why?
**Answer:** It is a `uvm_component`. It needs to persist in the testbench hierarchy throughout the simulation, participate in phases (like `connect_phase`), and hold TLM exports.

## Task 2: Connection

### Fill in the blanks to connect a driver to a sequencer in an agent:

```systemverilog
function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  if (get_is_active() == UVM_ACTIVE) begin
    // Connect driver to sequencer here:
    driver.seq_item_port.connect(sequencer.seq_item_export);
  end
endfunction
```

## Task 3: m_sequencer vs p_sequencer

### Question 1: What is the macro used to declare a `p_sequencer`?
**Answer:** ``uvm_declare_p_sequencer(SEQUENCER_TYPE)`

### Question 2: Accessing config obj:

```systemverilog
class my_sequence extends uvm_sequence#(my_item);
  `uvm_object_utils(my_sequence)

  // 1. Declare p_sequencer here:
  `uvm_declare_p_sequencer(my_custom_sequencer)

  task body();
    // 2. Access the config object from the sequencer
    my_config_obj cfg = p_sequencer.my_config_obj;
  endtask
endclass
```

## Task 4: Arbitration

### Question 1: What is the default arbitration algorithm used by a UVM sequencer?
**Answer:** FIFO arbitration (`UVM_SEQ_ARB_FIFO`).

### Question 2: If two sequences call `start_item()` at the exact same time, and the sequencer is using `UVM_SEQ_ARB_STRICT_FIFO`, how does it decide which sequence goes first?
**Answer:** It first checks the priority of the sequences (assigned when calling `start()`). The sequence with the higher priority goes first. If the priorities are identical, it falls back to FIFO behavior (whichever request reached the sequencer queue slightly earlier, or based on simulator evaluation order if perfectly simultaneous).
