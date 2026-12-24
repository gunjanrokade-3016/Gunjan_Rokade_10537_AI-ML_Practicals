# Experiment 23: Tic-Tac-Toe using Minimax

board = [" "] * 9

def display():
    for i in range(0, 9, 3):
        print(board[i:i+3])

def winner(p):
    wins = [(0,1,2), (3,4,5), (6,7,8),
            (0,3,6), (1,4,7), (2,5,8),
            (0,4,8), (2,4,6)]

    return any(all(board[i] == p for i in w)
               for w in wins)

def minimax(is_max):
    if winner("O"):
        return 1
    if winner("X"):
        return -1
    if " " not in board:
        return 0

    scores = []

    for i in range(9):
        if board[i] == " ":
            board[i] = "O" if is_max else "X"
            scores.append(minimax(not is_max))
            board[i] = " "

    return max(scores) if is_max else min(scores)

while True:
    display()

    move = int(input("Enter position (1-9): ")) - 1

    if move < 0 or move > 8 or board[move] != " ":
        print("Invalid move")
        continue

    board[move] = "X"

    if winner("X"):
        display()
        print("You Win!")
        break

    if " " not in board:
        display()
        print("Draw!")
        break

    best_score = -float("inf")
    best_move = None

    for i in range(9):
        if board[i] == " ":
            board[i] = "O"
            score = minimax(False)
            board[i] = " "

            if score > best_score:
                best_score = score
                best_move = i

    board[best_move] = "O"

    if winner("O"):
        display()
        print("Computer Wins!")
        break

    if " " not in board:
        display()
        print("Draw!")
        break