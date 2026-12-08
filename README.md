# Library Late Fee Calculator

A console-based Dart program that computes late fees for returned library books at PHP 5 per day.

Created for PC16 - Mobile Development with Lab, Week 8.

**Author:** Ronin C. Gunday (3.1BSIT)

## Features

- Computes the late fee for each returned book
- Shows a different message for on-time and late returns
- Handles invalid input such as letters or negative numbers without crashing
- Returns the total late fee

## Dart Concepts Used

- **Conditional:** `if/else` checks whether a book is late.
- **Loop:** a `for` loop processes each book.
- **Function:** `calculateTotalFee()` takes a list of inputs and returns the total.
- **Error handling:** `try` with `on FormatException` catches bad input.

## How to Run

Paste `late_fee_calculator.dart` into [DartPad](https://dartpad.dev) and click **Run**, or use the Dart SDK:

```
dart run late_fee_calculator.dart
```

## Expected Output

```
--- Library Late Fee Calculator ---
Book 1: Returned on time. No fee.
Book 2: 3 day(s) late. Fee: PHP 15
Book 3: Invalid input "abc". Enter a whole number, 0 or higher.
Book 4: 7 day(s) late. Fee: PHP 35
Book 5: Invalid input "-2". Enter a whole number, 0 or higher.

Total late fee: PHP 50
```
