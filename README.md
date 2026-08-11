# Verilog Snake Game 🐍

## Description

This project implements a simple **Snake Game using Verilog HDL**. The game is designed using digital logic and can be simulated using tools such as **Icarus Verilog, ModelSim, QuestaSim, or Vivado**.

The snake moves continuously on a grid. The player controls its direction using four input buttons. When the snake reaches the food, its length increases and the score is incremented. The game ends when the snake collides with the boundary or with its own body.

## Features

* Snake movement in four directions
* Food generation
* Snake growth after eating food
* Collision detection
* Score counter
* Reset functionality
* Synthesizable Verilog design
* Verilog testbench for simulation

## Inputs

| Signal  | Description          |
| ------- | -------------------- |
| `clk`   | System clock         |
| `reset` | Resets the game      |
| `up`    | Moves snake upward   |
| `down`  | Moves snake downward |
| `left`  | Moves snake left     |
| `right` | Moves snake right    |

## Outputs

| Signal      | Description                   |
| ----------- | ----------------------------- |
| `snake_x`   | X-coordinate of snake head    |
| `snake_y`   | Y-coordinate of snake head    |
| `food_x`    | X-coordinate of food          |
| `food_y`    | Y-coordinate of food          |
| `score`     | Current game score            |
| `game_over` | Indicates game-over condition |

## Working Principle

1. The game starts after reset.
2. The snake starts from the center of the game grid.
3. The snake moves according to the selected direction.
4. Food is placed at a different grid position.
5. When the snake reaches the food:

   * The snake length increases.
   * The score increases.
   * New food is generated.
6. If the snake reaches the boundary or its own body, `game_over` becomes high.

## Simulation

The testbench generates the clock and reset signals and applies different movement commands to the Snake Game module.

Example simulation sequence:

```text
Time       Direction       Snake Position       Food       Score
----------------------------------------------------------------
0 ns       Reset           Center               (7,7)       0
20 ns      Right           (6,5)                (7,7)       0
40 ns      Right           (7,5)                (7,7)       0
60 ns      Down            (8,5)                (7,7)       0
80 ns      Down            (8,6)                (7,7)       0
100 ns     Left            (7,6)                (7,7)       0
120 ns     Up              (7,5)                (7,7)       0
```

Waveforms can be viewed using **GTKWave, ModelSim, QuestaSim, or Vivado Simulator**.

## Tools Required

* Verilog HDL
* Icarus Verilog / ModelSim / QuestaSim / Vivado
* GTKWave for waveform viewing

## Applications

* FPGA-based game development
* Digital logic design
* Verilog HDL learning
* Finite-state machine design
* Hardware-based gaming systems

## Future Improvements

* VGA display output
* Seven-segment score display
* Higher-resolution game board
* Random food generation using LFSR
* Multiple difficulty levels
* Sound effects

## Author

**Verilog Snake Game Project**
