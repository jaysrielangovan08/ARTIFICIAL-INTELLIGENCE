# Sort sentence alphabetically
sentence = input("Enter a sentence: ")
words = sentence.split()
words.sort()
sorted_sentence = ' '.join(words)
print("Sorted Sentence:", sorted_sentence)
