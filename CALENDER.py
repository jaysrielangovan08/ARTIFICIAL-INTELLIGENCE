# Python program to generate calendar for a given month and year

import calendar

# Take input from user
year = int(input("Enter year: "))
month = int(input("Enter month (1-12): "))

# Display the calendar
print("\nHere is the calendar:")
print(calendar.month(year, month))
