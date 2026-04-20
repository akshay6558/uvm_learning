# Concept 10: UVM Component Architecture and Phases

While `uvm_object`s (like sequences and transactions) have a transient lifespan, `uvm_component`s form the permanent, static structure of the testbench.

## The UVM Component Tree

Components are arranged hierarchically. They are created during the `build_phase` from the top down.

```mermaid
graph TD
    Test[uvm_test] --> Env[uvm_env]
    Env --> Agent1[uvm_agent (Master)]
    Env --> Agent2[uvm_agent (Slave)]
    Env --> SB[uvm_scoreboard]

    Agent1 --> SQR1[uvm_sequencer]
    Agent1 --> DRV1[uvm_driver]
    Agent1 --> MON1[uvm_monitor]
```

## UVM Phases

Phases synchronize the execution of components. You cannot drive stimulus until all components are built, connected, and reset.

Phases execute sequentially. Most phases are *functions* (execute in 0 time). Only the `run_phase` (and reset/main sub-phases) is a *task* (consumes simulation time).

### Standard Execution Order:

1.  **build_phase()**: (Top-Down) Instantiate sub-components and get configurations.
2.  **connect_phase()**: (Bottom-Up) Connect ports and exports (e.g., monitor to scoreboard, sequencer to driver).
3.  **end_of_elaboration_phase()**: (Bottom-Up) Final structural checks before simulation starts.
4.  **start_of_simulation_phase()**: (Bottom-Up) Print topology, set up initial state.
5.  **run_phase()**: (Parallel) **TASK**. This is where time-consuming simulation happens (sequences run, drivers wiggle pins).
6.  **extract_phase()**: (Bottom-Up) Gather data from scoreboards/coverage after run finishes.
7.  **check_phase()**: (Bottom-Up) Verify gathered data (did the test pass?).
8.  **report_phase()**: (Bottom-Up) Print final pass/fail results.

## Phase Objections

Because the `run_phase` runs in parallel across all components, how does UVM know when the test is finished? **Objections.**

If a component (usually a sequence) needs time to execute, it *raises* an objection. When it is finished, it *drops* the objection. When the total objection count across the entire testbench reaches zero, UVM ends the `run_phase` and moves to `extract_phase`.

```systemverilog
task body();
  // Tell UVM not to end the test yet
  if (starting_phase != null) starting_phase.raise_objection(this);

  // Do time-consuming stuff...
  #100;

  // Tell UVM we are done
  if (starting_phase != null) starting_phase.drop_objection(this);
endtask
```
