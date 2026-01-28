# Wumpus World Solver in Prolog

A Prolog-based implementation of an intelligent agent for the Wumpus World game, using logical reasoning and knowledge representation to navigate and solve the classic AI problem.

## Overview

This project implements a logical reasoning system for the Wumpus World game using Prolog. The agent uses first-order logic to represent game state, infer safe actions, and navigate through the dangerous environment while avoiding pits and the Wumpus.

## Features

- ✅ **Logical Knowledge Representation**: Game state represented as Prolog facts and rules
- ✅ **Inference Engine**: Automatic deduction of safe moves and game state
- ✅ **Action Planning**: Decision-making based on logical reasoning
- ✅ **State Tracking**: Dynamic tracking of agent position, direction, and observations
- ✅ **Safety Reasoning**: Inference of safe and dangerous locations

## Wumpus World Game

Wumpus World is a classic AI problem where an agent must:
- Navigate a grid world
- Avoid pits (deadly)
- Avoid the Wumpus (deadly monster)
- Collect gold
- Exit safely

### Percepts
- **Stench**: Smell indicates Wumpus nearby
- **Breeze**: Breeze indicates pit nearby
- **Glitter**: Gold is in current location
- **Bump**: Hit a wall
- **Scream**: Wumpus was killed

### Actions
- **forward**: Move forward
- **turnLeft/turnRight**: Rotate 90 degrees
- **grab**: Pick up gold
- **shoot**: Fire arrow
- **climb**: Exit the cave

## Files

- **`rules.pl`**: Main knowledge base with game rules and inference logic
- **`test_runner.pl`**: Test runner for validating the knowledge base
- **`kb*.pl`**: Various knowledge base files for different test scenarios

## Usage

### Loading the Rules
```prolog
:- [rules].
```

### Running Tests
```prolog
:- [test_runner].
run('kb3.pl').
```

### Querying Game State
```prolog
% Check agent location
location(T, X, Y).

% Check agent direction
direction(T, D).

% Check if location is safe
safe(X, Y).

% Check if Wumpus is at location
isWumpus(X, Y).
```

## Knowledge Base Structure

The knowledge base includes:
- **Location tracking**: Agent position over time
- **Direction tracking**: Agent orientation
- **Percept processing**: Interpretation of sensor data
- **Safety inference**: Deduction of safe locations
- **Action planning**: Selection of optimal actions

## Key Predicates

- `location(T, X, Y)`: Agent position at time T
- `direction(T, D)`: Agent direction at time T
- `safe(X, Y)`: Location (X,Y) is safe
- `isWumpus(X, Y)`: Wumpus is at (X,Y)
- `wallInFront(T)`: Wall detected in front at time T
- `isWinner(T)`: Agent successfully exited at time T

## Example Scenarios

The project includes multiple knowledge base files (`kb3.pl`, `kb4.pl`, `kb6.pl`, `kb7.pl`) representing different game scenarios for testing the inference system.

## Technologies

- Prolog
- First-Order Logic
- Knowledge Representation
- Automated Reasoning
- AI Problem Solving

## Author

Ceyda İrem Irwin
