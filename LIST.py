# List Operations
nested_list = [[1, 2], [3, 4]]
print("Nested List:", nested_list)

length = len(nested_list)
print("Length of list:", length)

list1 = [1, 2]
list2 = [4,8]
concat = list1 + list2
print("Concatenated List:", concat)

print("Membership Check:", 2 in list1)

print("Iteration:")
for item in list1:
    print(item)

print("Indexing:", list1[0])
print("Slicing:", list1[0:2])
