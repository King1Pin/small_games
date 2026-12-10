# Snake & Ladder — Game Logic

## Purpose

Snake & Ladder is a board race for two local players. Players roll a die, move their token forward, climb ladders, and slide down snakes. The first player to reach the final board cell wins.

## Starting state

- The board contains numbered cells from 1 through 100.
- Both players begin before cell 1, at position 0.
- Player 1 takes the first turn.
- The game has no winner.

## Board layout

### Ladders

| Bottom | Top |
| --- | --- |
| 4 | 14 |
| 9 | 31 |
| 20 | 38 |
| 28 | 84 |
| 40 | 59 |
| 51 | 67 |
| 63 | 81 |
| 71 | 91 |

### Snakes

| Head | Tail |
| --- | --- |
| 17 | 7 |
| 54 | 34 |
| 62 | 19 |
| 64 | 60 |
| 87 | 36 |
| 93 | 73 |
| 95 | 75 |
| 99 | 78 |

## Turn rules

- The active player rolls a six-sided die that returns a number from 1 through 6.
- The player's token moves forward by the rolled number.
- If the resulting cell is the bottom of a ladder, move the token to that ladder's top cell.
- If the resulting cell is the head of a snake, move the token to that snake's tail cell.
- After the move is complete, the turn passes to the other player unless the game has ended.

## Final-cell rule

- A player must land exactly on cell 100 to win.
- If a roll would move a player beyond cell 100, the token does not move and the turn passes to the other player.

## Winning condition

- The first player whose token reaches cell 100 wins.
- No further die rolls are accepted after a player wins.

## Restart

- Restart returns both players to position 0.
- Player 1 becomes the active player.
- Winner state is cleared.

## Scores

- Track Player 1 wins and Player 2 wins for the current app session.
- A win increases the matching player's score by one.
- Restarting a game keeps the current scores.
- Reset scores clears both scores.
- Persisting scores after the app is closed will be added in a later phase.
