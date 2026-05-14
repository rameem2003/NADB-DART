void main() {
  final List<String> names = ['Alice', 'Bob', 'Charlie', 'David', 'Eve'];

  names.add("Frank");
  names.remove("Charlie");

  // names.sort();

  print(names);
  print(names.length);

  final List<Map<String, dynamic>> people = [
    {'name': 'Alice', 'age': 25},
    {'name': 'Bob', 'age': 30},
    {'name': 'Charlie', 'age': 22},
    {'name': 'David', 'age': 28},
    {'name': 'Eve', 'age': 35},
  ];

  people.addAll([
    {"name": "Frank", "age": 40},
    {"name": "Grace", "age": 27}
  ]);
// sort by age ascending
  people.sort((a, b) => a['age'].compareTo(b['age']));

  // set
  final Set<String> uniqueNames = {'Alice', 'Bob', 'Charlie', 'David', 'Eve'};
  print(uniqueNames);

  // print(people);

  // for (var person in people) {
  //   print("${person['name']} is ${person['age']} years old.");
  // }

  final Map<String, int> nameToAge = {
    'Alice': 25,
    'Bob': 30,
    'Charlie': 22,
    'David': 28,
    'Eve': 35,
  };

  nameToAge.forEach((name, age) {
    print("$name is $age years old.");
  });

  people.forEach((person) {
    print("${person['name']} i ${person['age']} years old.");
  });

  final List<Map<String, dynamic>> students = [
    {"name": "Alice", "grade": 23},
    {"name": "Bob", "grade": 25},
    {"name": "Charlie", "grade": 30},
    {"name": "David", "grade": 90},
    {"name": "Eve", "grade": 88},
  ];

  final data = students.where((s) => s["grade"] > 80).toList();
  print(data);

  final revise = students.map((s) => {...s, "grade": s["grade"] + 5});
  print(revise);

  // if use forEach, it will modify the original list
  // students.forEach((s) => s["grade"] += 5);

  final hasAlice = students.any((s) => s["name"].startsWith("Alice"));
  print(hasAlice);
}
