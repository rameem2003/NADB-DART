enum Name { shafiq, cat }

void main() {
  final shafiq = Person(name: "Shafiq", age: 25);
  final rafiq = Person(name: "Rafiq", age: 30);
  final cat = Cat();
  shafiq.canWalk();
  shafiq._int;

  cat.canWalk();
}

abstract class Animal {
  final String name;
  final int _int; // private

  Animal({required this.name, required int int})
      : _int = int; // not correct, mixin class cannot have constructor

  void eat() {
    print("Animal is eating");
  }

  void canWalk() {
    print("Animal can walk");
  }
}

// Person class extends Animal class, which means it inherits the properties and methods of the Animal class
class Person extends Animal {
  final String name;
  final int age;

  // constructor with named parameter
  // Person(
  //     {required this.name,
  //     required this.age}); // constructor with named parameter
  Person({required this.name, required this.age, required this._int})
      : super(name: name, _int: _int);

  // factory constructor
  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(name: json['name'], age: json['age'], _int: json['int']);
  }

  @override
  void canWalk() {
    print("$name can walk");
  }
}

class Cat extends Animal {
  Cat() : super(name: "Cat");
  @override
  void canWalk() {
    super.canWalk(); // calling the canWalk method of the Animal class
  }
}
