# Tic-Tac-Toe — Game Logic

## Purpose

Tic-Tac-Toe is played on a 3 by 3 board. The objective is to place three matching marks in a horizontal, vertical, or diagonal line.

## Game modes

- Local two-player: Player X and Player O take turns on the same device.
- Single-player: The user is Player X and the computer is Player O.
- The player chooses a mode before each new game.
- When playing against the computer, the player chooses a difficulty before the game begins.

### Computer difficulty

- **Easy:** The computer plays like a beginner. It usually chooses a weak or random move and often misses defensive moves. Across a typical set of games, it is intended to win roughly 1–3 games out of 10; draws count as games that it did not win.
- **Medium:** The computer mixes basic tactics with recoverable mistakes. It can take clear wins and sometimes blocks an immediate loss, but it does not play perfectly. Across a typical set of games, it is intended to win roughly 3–7 games out of 10; draws count as games that it did not win.
- **Hard:** The computer uses an optimal strategy. It never deliberately allows a forced loss, takes a winning line whenever one is available, and exploits player mistakes. An optimal player can still force a draw, so an exact win ratio cannot be guaranteed.

## Starting state

- The board has nine empty cells.
- Player X always takes the first turn.
- There is no winner and the game is not a draw.

## Turns and valid moves

- The active player selects one empty cell.
- The selected cell receives that player's mark: X or O.
- A marked cell cannot be selected again.
- A move is invalid if the game is already over or the cell is already marked.
- After a valid move, the active player changes from X to O or from O to X, unless the move ends the game.
- In single-player mode, the computer makes its move after Player X makes a valid non-winning move.

## Winning condition

A player wins immediately after placing a mark that completes any one of these lines:

- Any horizontal row.
- Any vertical column.
- The top-left to bottom-right diagonal.
- The top-right to bottom-left diagonal.

## Draw condition

The game is a draw when all nine cells are marked and neither player has won.

## End of game

- When there is a winner, show the winning player.
- When there is a draw, show a draw message.
- No further moves are accepted after the game ends.
- Against the computer, a player win gives a soft green background flash; a computer win gives a soft red background flash. Draws do not flash the background.

## Restart

- Restart clears all nine cells.
- Player X becomes the active player.
- Winner and draw state are cleared.

## Scores

- Track X wins, O wins, and draws for the current app session.
- A completed game increases exactly one matching score by one.
- Restarting a game keeps the current session scores.
- Reset scores clears all three scores.
- Persisting scores after the app is closed will be added in a later phase.
