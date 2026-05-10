# Checkpoint 8: Scoreboard Design

Review Concept 3 (`docs/concepts/03_scoreboard_design.md`) and answer the following:

1. What macro is used to create distinct TLM implementation ports so a scoreboard can have multiple `write` functions?
2. Briefly describe the typical flow inside a scoreboard when an "actual" transaction is received.
3. Why is it beneficial to use `t.compare(exp)` rather than manually comparing every field inside the scoreboard?
