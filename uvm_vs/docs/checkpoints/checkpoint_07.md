# Checkpoint 7: Sequencer Architecture

## Task 1: Sequencer Fundamentals

### Question 1: What is the primary role of a sequencer?
- Your answer:

### Question 2: Is `uvm_sequencer` a `uvm_object` or `uvm_component`? Why?
- Your answer:

## Task 2: Connection

### Fill in the blanks to connect a driver to a sequencer in an agent:

```systemverilog
function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  if (get_is_active() == UVM_ACTIVE) begin
    // Connect driver to sequencer here:
    // YOUR CODE:

  end
endfunction
```

## Task 3: m_sequencer vs p_sequencer

### Question 1: What is the macro used to declare a `p_sequencer`?
- Your answer:

### Question 2: If a sequence needs to access `my_config_obj` stored inside `my_custom_sequencer`, how does it do so using `p_sequencer`?

```systemverilog
class my_sequence extends uvm_sequence#(my_item);
  `uvm_object_utils(my_sequence)

  // 1. Declare p_sequencer here:


  task body();
    // 2. Access the config object from the sequencer
    // my_config_obj cfg = ... ;
  endtask
endclass
```

## Task 4: Arbitration

### Question 1: What is the default arbitration algorithm used by a UVM sequencer?
- Your answer:

### Question 2: If two sequences call `start_item()` at the exact same time, and the sequencer is using `UVM_SEQ_ARB_STRICT_FIFO`, how does it decide which sequence goes first?
- Your answer:
