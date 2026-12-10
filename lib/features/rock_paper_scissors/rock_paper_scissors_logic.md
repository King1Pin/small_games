# Rock-Paper-Scissors — Game Logic

## Purpose

The player chooses Rock, Paper, or Scissors. The computer makes one random choice. The two choices determine the outcome of one round.

## Starting state

- No player choice, computer choice, or round outcome is displayed.
- The player can choose Rock, Paper, or Scissors.

## Round rules

- Rock defeats Scissors.
- Scissors defeats Paper.
- Paper defeats Rock.
- Matching choices result in a draw.
- The computer makes one random valid choice each round.

## End of a round

- Show both choices and whether the player won, lost, or drew.
- The player may start another round at any time after an outcome is shown.

## Scores

- Track player wins, computer wins, and draws for the current app session.
- A completed round increases exactly one matching score by one.
- Reset scores clears all three scores.
- Persisting scores after the app is closed will be added in a later phase.
