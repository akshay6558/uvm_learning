# Checkpoint 1: Sequence Flow

## Task: Draw the flow from Test → Sequencer → Driver → DUT

### Instructions:
1. Draw a sequence diagram showing all components
2. Mark where each method is called:
   - `start()`
   - `start_item()`
   - `finish_item()`
   - `get_next_item()`
   - `item_done()`

### Your Diagram:

```
[Draw here using ASCII art or describe in detail]

TEST                SEQUENCE            SEQUENCER           DRIVER
 |      start()               |                     |                 |
 |                     |    start_item()                 |                 | get_next_item();
 |                     |    finish_item()                 |                 |item_done();
```description is start() start the sequence then it goes inside the body 
then start_item is called then wait for driver response or else beginning of the simulation driver get_next_item will be called first 
then the randomization data is done then finsih_item is called blcoking
then the data is passed to the driver then driver drives the signals on the vif
 then the item_done is passed from the driver then the finish_item is unblocked and conitunes the next instruction s 

### Questions to Answer:

1. **Who calls `start_item()`?**
   - Answer: this is called inside the sequence , it waits for the sequencer permsission to generate the data on the fly 

2. **What does sequencer do when it receives `start_item()`?**
   - Answer: if the if the start_item calls first then seqiuencer checks with driver whether the previous transaction is completed and driver is free or not by the driver resposne item_done() task call 

3. **When does `finish_item()` return control to sequence?**
   - Answer:finsih_item() is called inside th sequence and this blocking and it waits till the driver calls the item_done() task from driver side 

4. **Can multiple sequences run on same sequencer simultaneously?**
   - Answer: yes ( need to have more deeper understanding , but i know it is yes confidently , beacuse sequencer acts like arbitrator )

5. **What happens if driver is busy when `start_item()` is called?**
   - Answer: the randomization will not start and it wait for driver to ask for data 

### Verification:
After completing, run this thought experiment:
- If sequence generates 10 items
- Each takes 5 clock cycles to drive
- How long does sequence.body() take to complete?
10 * 5 = 50 
Your answer:
50 clcok cycles 