# Checkpoint 7: Monitors and Analysis Ports - SOLUTIONS

## 📝 Questions & Answers

### Q1: What is the primary difference between a `uvm_driver` and a `uvm_monitor`?
**Answer:**
A driver is an active component that converts transaction-level objects into physical pin wiggles on the interface. A monitor is a passive component that merely observes the interface and converts pin-level wiggles back into transaction-level objects.

---

### Q2: Why does a monitor use a `uvm_analysis_port` instead of a standard `uvm_put_port` or `seq_item_port`?
**Answer:**
An analysis port implements a publish-subscribe (broadcasting) pattern. This allows the monitor to send a single transaction to multiple components simultaneously (e.g., a scoreboard, a coverage collector, and a logger) without needing to know who or how many subscribers exist.

---

### Q3: What happens if a monitor writes to its analysis port, but there are no subscribers (e.g., no scoreboard is connected)?
**Answer:**
Nothing happens. The write method of an analysis port simply iterates over all connected subscribers and calls their write methods. If the subscriber list is empty, the function returns immediately without an error.

---

### Q4: Should a monitor ever drive a signal (e.g., `vif.ready = 1;`) on the physical interface? Why or why not?
**Answer:**
No. A monitor must remain strictly passive. Driving signals from a monitor can cause race conditions or multiple-driver conflicts on the bus, and it violates the separation of concerns in UVM where only drivers are permitted to stimulate the interface.
