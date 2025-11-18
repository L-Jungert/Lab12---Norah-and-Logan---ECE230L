# Lab 11 - Counters and Dividers

In this lab, we learned how to make clock dividers from two types of counters.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Questions

Summary:
In this lab we built both ripple counters and modulo counters to slow the Basys board clock down to a clock we could analyze using ripple counters. We also tested a ring counter to see how its pattern cycles and how clock division changes based on the counter design.


### 1 - Why does the Modulo Counter actually divide clocks by 2 * Count?
The modulo counter divides by 2×Count because each T flip-flop toggles every two input edges, so completing a full count cycle takes twice the number of states.


### 2 - Why does the ring counter's output go to all 1s on the first clock cycle?
The ring counter goes to all 1s on the first clock because the flip-flops power up in an unknown state and the first shift forces the register into a stable all-1 pattern.


### 3 - What width of ring counter would you use to get to an output of ~1KHz?
You’d need about a 100,000-bit ring counter to divide the 100 MHz clock down to ~1 kHz.
