# 06. UVM Sequencer Hierarchy & Virtual Sequences

As verification environments scale, a single sequencer isn't enough. We need to coordinate multiple sequencers (e.g., AXI, APB, Interrupts) simultaneously.

## 👑 Virtual Sequences

A Virtual Sequence is a special sequence that does **not** generate items for a specific driver. Instead, it generates and starts other sequences (sub-sequences) on their respective sequencers.

- It acts as an orchestrator.
- It is typically started on `null` (or a dedicated virtual sequencer).

```systemverilog
class my_virtual_seq extends uvm_sequence;
  axi_sequencer axi_sqr;
  apb_sequencer apb_sqr;

  task body();
    axi_seq_type seq1 = axi_seq_type::type_id::create("seq1");
    apb_seq_type seq2 = apb_seq_type::type_id::create("seq2");

    fork
      seq1.start(axi_sqr);
      seq2.start(apb_sqr);
    join
  endtask
endclass
```

## 🔄 `m_sequencer` vs `p_sequencer`

When a sequence runs, it needs to know which sequencer it is running on.

### `m_sequencer`
- The default, base-class handle provided by UVM (`uvm_sequencer_base m_sequencer`).
- It is generic. You can't access specific variables of your custom sequencer through it without casting.

### `p_sequencer`
- A specific, strongly-typed handle to your custom sequencer.
- Created using the macro ``uvm_declare_p_sequencer(my_custom_sequencer)`.
- Allows the sequence to directly access configuration properties or handles stored in the custom sequencer.

```systemverilog
class my_seq extends uvm_sequence;
  `uvm_declare_p_sequencer(my_custom_sequencer)

  task body();
    // Accessing a variable directly from the specific sequencer
    if (p_sequencer.config_flag == 1) begin
       // do something
    end
  endtask
endclass
```

## 🕸️ Sequencer Interaction Diagram

```mermaid
sequenceDiagram
    participant Test
    participant VSeq as Virtual Sequence
    participant Seq1 as AXI Sequence
    participant Seq2 as APB Sequence
    participant Sqr1 as AXI Sequencer
    participant Sqr2 as APB Sequencer

    Test->>VSeq: start(null)
    Note over VSeq: Assigns sequencer handles<br/>(axi_sqr, apb_sqr)
    VSeq->>Seq1: create()
    VSeq->>Seq2: create()

    par Parallel Execution
        VSeq->>Seq1: start(axi_sqr)
        Seq1->>Sqr1: item_done/get_next_item
        and
        VSeq->>Seq2: start(apb_sqr)
        Seq2->>Sqr2: item_done/get_next_item
    end
```
