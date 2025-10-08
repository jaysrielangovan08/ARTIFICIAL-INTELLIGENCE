# Simple 8-Puzzle Solver (Manual Moves)

# Goal state
goal = [[1,2,3],[4,5,6],[7,8,0]]

# Input initial state
print("Enter initial 8-puzzle state (use 0 for empty space):")
puzzle = []
for i in range(3):
    puzzle.append(list(map(int, input(f"Row {i+1}: ").split())))

# Just show input and goal for simplicity
print("\nInitial State:")
for row in puzzle:
    print(row)

print("\nGoal State:")
for row in goal:
    print(row)

print("\nNote: This program only shows the initial and goal states.")
print("Manual moves are required to solve the puzzle in this simple version.")
