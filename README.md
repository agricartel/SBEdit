# SBEdit

Scoreboard editor for the UMBC Super Smash Bros. Club.

A small command-line tool that writes the current match state — player names,
scores, and tournament round — to individual `.txt` files in the working
directory. These files are meant to be used as text sources in OBS (or similar
streaming software) so the on-stream scoreboard updates live as you type
commands.

## Build

Requires a C compiler (`gcc` or `clang`) and `make`:

```sh
make
```

This produces the `sbedit` executable. To remove build output:

```sh
make clean
```

## Usage

Run the editor from the directory where you want the scoreboard files written:

```sh
./sbedit
```

On startup it creates the scoreboard files if they don't already exist; if they
do, the existing names, scores, and round are preserved so a match survives
restarting the editor. Enter commands at the `>` prompt:

| Command          | Description                                             |
| ---------------- | ------------------------------------------------------- |
| `help`           | Display the help menu                                   |
| `exit`           | Exit the program                                        |
| `p1s <integer>`  | Set Player 1's score                                    |
| `p1n <string>`   | Set Player 1's name                                     |
| `p1i`            | Increment Player 1's score                              |
| `p1r`            | Reset Player 1's score to 0                             |
| `p2s <integer>`  | Set Player 2's score                                    |
| `p2n <string>`   | Set Player 2's name                                     |
| `p2i`            | Increment Player 2's score                              |
| `p2r`            | Reset Player 2's score to 0                             |
| `mr <subcommand>`| Set the current round (see subcommands below)           |

### Round subcommands (`mr`)

| Subcommand | Round                          |
| ---------- | ------------------------------ |
| `w1`–`w4`  | Winner's Round 1–4             |
| `wq`       | Winner's Quarter-final         |
| `ws`       | Winner's Semi-final            |
| `wf`       | Winner's Final                 |
| `gf`       | Grand Final                    |
| `br`       | Grand Final (Bracket Reset)    |
| `l1`–`l4`  | Loser's Round 1–4              |
| `lq`       | Loser's Quarter-final          |
| `ls`       | Loser's Semi-final             |
| `lf`       | Loser's Final                  |

## Generated files

Running the editor creates the following files in the working directory:

- `Player1.txt`, `Player2.txt` — player names
- `Player1Score.txt`, `Player2Score.txt` — player scores
- `Round.txt` — current round
