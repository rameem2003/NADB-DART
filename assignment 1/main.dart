import 'dart:io';

void main() {
  stdout.write("Enter your monthly income:");
  int income = int.parse(stdin.readLineSync()!);

  Map<String, double?> expenses = {};

  List<String> categories = [
    "Food",
    "Rent",
    "Transport",
  ];

  // Collect expenses for each category
  for (String category in categories) {
    stdout.write("Enter your $category expenses:");

    String? input = stdin.readLineSync();

    expenses[category] = input == null || input.isEmpty
        ? null
        : double.parse(input); // Handle null or empty input as zero
  }

  // Calculate total expenses

  double totalExpenses = 0;

  expenses.forEach((category, amount) {
    totalExpenses += amount ?? 0;
  });

  // Calculate remaining income
  double remainingIncome = income - totalExpenses;

  // Savings percentage
  double savingsPercentage = ((remainingIncome / income) * 100);

  // Print summary
  print("\n========= Monthly Budget Summary =========");

  print("Income: \$${income.toStringAsFixed(2)}");

  print("\nExpenses:");
  expenses.forEach((category, amount) {
    print(
      "$category: \$${(amount ?? 0).toStringAsFixed(2)}",
    );
  });

  print("\nTotal Expenses: \$${totalExpenses.toStringAsFixed(2)}");

  print("Remaining Balance: \$${remainingIncome.toStringAsFixed(2)}");

  print("Savings Percentage: ${savingsPercentage.toStringAsFixed(2)}%");

  print("==========================================");
}
