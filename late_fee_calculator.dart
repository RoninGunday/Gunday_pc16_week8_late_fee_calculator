// PC16 - Week 8: Dart Programming Fundamentals (Part 2)
// Name: Ronin C. Gunday
// Section: 3.1BSIT

const int feePerDay = 5; // late fee in pesos

// Function: takes a list of inputs and returns the total late fee
int calculateTotalFee(List<String> daysLateInputs) {
  int total = 0;

  // Loop: runs once for each returned book
  for (int i = 0; i < daysLateInputs.length; i++) {
    String input = daysLateInputs[i];

    // Error handling: bad input will not crash the program
    try {
      int days = int.parse(input);

      if (days < 0) {
        throw FormatException('Days cannot be negative');
      }

      // Conditional: different message for each case
      if (days == 0) {
        print('Book ${i + 1}: Returned on time. No fee.');
      } else {
        int fee = days * feePerDay;
        total += fee;
        print('Book ${i + 1}: $days day(s) late. Fee: PHP $fee');
      }
    } on FormatException {
      print('Book ${i + 1}: Invalid input "$input". '
          'Enter a whole number, 0 or higher.');
    }
  }

  return total;
}

void main() {
  // "abc" and "-2" are bad inputs used to test the try/catch
  List<String> daysLate = ['0', '3', 'abc', '7', '-2'];

  print('--- Library Late Fee Calculator ---');
  int totalFee = calculateTotalFee(daysLate);
  print('\nTotal late fee: PHP $totalFee');
}
