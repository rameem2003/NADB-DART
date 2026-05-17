import 'dart:io';

void main() {
  print("Welcome to Student Manager");

  final List<Map<String, dynamic>> students = [];

  while (true) {
    print("1. Add Student");
    print("2. View Students");
    print("3. Delete Student");
    print("4. Exit");

    final choice = stdin.readLineSync();

    switch (choice) {
      case "1":
        addStudent(students);
        break;
      case "2":
        print(students);
        break;
      case "3":
        deleteStudent(students);
        break;
      case "4":
        exit(0);
      default:
        print("Invalid choice");
    }
  }
}

void addStudent(List<Map<String, dynamic>> students) {
  stdout.write("Enter student id: ");
  final id = int.parse(stdin.readLineSync()!);
  stdout.write("Name: ");
  final name = stdin.readLineSync();
  stdout.write("Marks: ");
  final marks = int.parse(stdin.readLineSync()!);

  // check same id
  if (students.any((student) => student["id"] == id)) {
    print("Student with id $id already exists.");
    return;
  }

  students.add({"id": id, "name": name, "marks": marks});
  print(students);
}

void deleteStudent(List<Map<String, dynamic>> students) {
  stdout.write("Enter student id to delete: ");
  final id = int.parse(stdin.readLineSync()!);
  students.removeWhere((student) => student["id"] == id);
  print(students);
}
