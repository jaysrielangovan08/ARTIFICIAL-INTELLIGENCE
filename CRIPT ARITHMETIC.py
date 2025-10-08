import itertools

# Function to solve the crypt-arithmetic problem
def solve():
    # Unique letters in the equation SEND + MORE = MONEY
    letters = "SENDMORY"
    digits = "0123456789"

    # Try all digit permutations for these letters
    for perm in itertools.permutations(digits, len(letters)):
        mapping = dict(zip(letters, perm))

        # Skip if leading letters are assigned '0'
        if mapping['S'] == '0' or mapping['M'] == '0':
            continue

        # Convert words into numbers
        send = int("".join(mapping[c] for c in "SEND"))
        more = int("".join(mapping[c] for c in "MORE"))
        money = int("".join(mapping[c] for c in "MONEY"))

        # Check if the equation holds
        if send + more == money:
            print("Solution Found!")
            print("SEND =", send)
            print("MORE =", more)
            print("MONEY =", money)
            return

    print("No solution found.")

# Main Program
solve()
