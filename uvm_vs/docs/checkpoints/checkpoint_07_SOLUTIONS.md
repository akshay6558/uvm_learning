# Checkpoint 07 Solutions: SystemVerilog Fundamentals

## Answers

1.  **OOP:** A `class` is a blueprint or template that defines properties (variables) and methods (functions/tasks). An `object` is a specific instance created from that blueprint residing in memory.
2.  **Data Structures:** A **queue** is the most appropriate structure because it can grow and shrink dynamically as transactions are added (`push`) or processed/removed (`pop`).
3.  **Copy/Clone:** During a shallow copy, only the handles (pointers) to the inner objects are copied. This means both the original object and the new object will point to the exact same inner objects in memory. Modifying the inner object via one handle affects the other.
4.  **Assertions:** An immediate assertion is evaluated instantaneously like an `if` statement when the code executes. A concurrent assertion runs continuously alongside the design, evaluating conditions over time (often across multiple clock cycles) based on a clock edge.
5.  **Coverage:** `bins` are used to categorize and track specific values, ranges of values, or transitions that a variable (defined in a `coverpoint`) takes during simulation. They define exactly what scenarios need to be "hit" to achieve coverage goals.