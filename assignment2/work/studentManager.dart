import 'dart:io';

void main() {
  print("Welcome to Student Manager");

  final List<Map<String, dynamic>> students = [];

  while (true) {
    print("1. Add Student");
    print("2. View Students");
    print("3. Exit");

    final choice = stdin.readLineSync();

    switch (choice) {
      case "1":
        addStudent(students);
        break;
      case "2":
        print(students);
        break;
      case "3":
        exit(0);
      default:
        print("Invalid choice");
    }
  }
}

void addStudent(List<Map<String, dynamic>> students) {
  stdout.write("Name: ");
  final name = stdin.readLineSync();
  stdout.write("Marks: ");
  final marks = int.parse(stdin.readLineSync()!);
  students.add({"name": name, "marks": marks});
  print(students);
}
