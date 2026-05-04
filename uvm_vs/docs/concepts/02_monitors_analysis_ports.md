# Concept 2: Monitors and Analysis Ports

## What is a uvm_monitor?

A `uvm_monitor` is a passive component responsible for observing activity on an interface, converting pin-level activity into transactions, and broadcasting them to other components (like scoreboards and coverage collectors).

### Key Differences from Drivers
| Feature | `uvm_driver` | `uvm_monitor` |
| :--- | :--- | :--- |
| **Activity** | Active (Drives signals) | Passive (Observes signals) |
| **Input** | Receives items from sequencer | Observes virtual interface |
| **Output** | Drives pins | Broadcasts items via analysis port |
| **Wait State** | Blocking (waits for items) | Continuously runs in a loop |

## What is a uvm_analysis_port?

A `uvm_analysis_port` is a specialized TLM (Transaction Level Modeling) port used for **broadcasting** transactions from one component to zero, one, or many other components.

### Key Characteristics:
1. **One-to-Many:** One port can connect to multiple subscribers.
2. **Non-Blocking:** The `write()` function executes immediately and must not consume simulation time.
3. **No Backpressure:** The monitor doesn't care if anyone is listening or how long they take to process the data.

## Monitor Implementation Flow

```systemverilog
class my_monitor extends uvm_monitor;
  `uvm_component_utils(my_monitor)

  // 1. Declare the port
  uvm_analysis_port #(my_item) ap;

  // 2. Build phase: Create the port
  function void build_phase(uvm_phase phase);
    ap = new("ap", this);
  endfunction

  // 3. Run phase: Observe and broadcast
  task run_phase(uvm_phase phase);
    my_item item;
    forever begin
      // Wait for interface events
      @(posedge vif.clk);
      if (vif.valid && vif.ready) begin
        // Create new item
        item = my_item::type_id::create("item");
        // Sample data
        item.data = vif.data;
        // Broadcast
        ap.write(item);
      end
    end
  endtask
endclass
```

## Ah-ha Moments
- The monitor should *never* modify the interface signals.
- `ap.write(item)` is a function, not a task, because it cannot consume time.
- You must create a *new* item object for every transaction, or else you will overwrite the old data in the subscribers!
