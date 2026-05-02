# Concept: UVM Architecture & Config DB

This section details how UVM components are assembled and configured.

## Agent Architecture

An Agent packages three core components: Driver, Sequencer, and Monitor.

```mermaid
graph TD
    A[Agent] --> S[Sequencer]
    A --> D[Driver]
    A --> M[Monitor]
    S -.->|seq_item_port connected to seq_item_export| D
    M --> AP((Analysis Port))
```
* **Active Agent:** Has Sequencer and Driver instantiated. Drives stimulus.
* **Passive Agent:** Has only the Monitor instantiated. Observes activity.

## Configuration Database (`uvm_config_db`) Memory Map Analogy

Think of the `uvm_config_db` as a global memory map accessible by string paths.

```mermaid
graph LR
    DB[(uvm_config_db)]
    T[Test] -- "set(this, '*env*', 'my_vif', vif)" --> DB
    E[Env] -- "get(this, '', 'my_vif', vif)" --> DB
```
* **set():** Places an item in the database with a specific string scope.
* **get():** Retrieves an item if the calling component matches the scope.

## Sequencer Casting (m_sequencer vs p_sequencer)

* `m_sequencer`: A generic handle of type `uvm_sequencer_base` built into every `uvm_sequence`. It only knows basic sequencer functions.
* `p_sequencer`: A typed handle to the specific sequencer executing the sequence. You must declare it using `` `uvm_declare_p_sequencer(target_type) ``.

```mermaid
graph TD
    S[Sequence] --> M[m_sequencer]
    S -.->|Macro casts m_sequencer to| P[p_sequencer]
    M -->|Can call| B[get_next_item]
    P -->|Can access| C[custom_property]
```
