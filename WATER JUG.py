from collections import deque

# Function to solve water jug problem
def water_jug(capacity1, capacity2, target):
    visited = set()
    q = deque([(0, 0)])   # start with both jugs empty

    while q:
        jug1, jug2 = q.popleft()

        if (jug1, jug2) in visited:
            continue
        visited.add((jug1, jug2))

        print(jug1, jug2)   # show step

        # If we reach target
        if jug1 == target or jug2 == target:
            print("Reached target!")
            return True

        # Possible operations
        states = [
            (capacity1, jug2),            # Fill jug1
            (jug1, capacity2),            # Fill jug2
            (0, jug2),                    # Empty jug1
            (jug1, 0),                    # Empty jug2
            (jug1 - min(jug1, capacity2 - jug2), jug2 + min(jug1, capacity2 - jug2)),  # Pour jug1 → jug2
            (jug1 + min(jug2, capacity1 - jug1), jug2 - min(jug2, capacity1 - jug1))   # Pour jug2 → jug1
        ]

        for state in states:
            if state not in visited:
                q.append(state)

    print("No solution possible.")
    return False


# Main Program
jug1_capacity = 4
jug2_capacity = 3
target = 2

print("Water Jug Problem (Jug1 =", jug1_capacity, "Jug2 =", jug2_capacity, "Target =", target, ")")
water_jug(jug1_capacity, jug2_capacity, target)
