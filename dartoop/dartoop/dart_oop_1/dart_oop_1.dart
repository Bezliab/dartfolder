// dart_advanced_oop.dart

// 1. Inheritance of Constructors
class Vehicle {
  String type;
  Vehicle(this.type);
  Vehicle.named(this.type, String color) {
    print("Named Vehicle constructor: \$type, \$color");
  }
}

class Car extends Vehicle {
  Car(String type) : super(type);
  Car.sportsCar() : super.named('Sports Car', 'Red');
}

// 2. Super in Dart
class Animal {
  void makeSound() {
    print("Animal makes a sound");
  }
}

class Dog extends Animal {
  @override
  void makeSound() {
    super.makeSound();
    print("Dog barks");
  }
}

// 3. Polymorphism
abstract class Shape {
  void draw();
}

class Circle implements Shape {
  @override
  void draw() {
    print("Drawing a circle");
  }
}

class Square implements Shape {
  @override
  void draw() {
    print("Drawing a square");
  }
}

// 4. Static in Dart
class MathUtils {
  static const double PI = 3.14159;

  static double add(double a, double b) {
    return a + b;
  }
}

// 5. Enum in Dart
enum Day {
  monday, tuesday, wednesday, thursday, friday, saturday, sunday
}

// 6. Abstract Class
abstract class Appliance {
  void turnOn();

  void plugIn() {
    print("Appliance plugged in.");
  }
}

class Refrigerator extends Appliance {
  @override
  void turnOn() {
    print("Refrigerator is cooling.");
  }
}

// 7. Interface in Dart
class LoggerInterface {
  void log(String message) {
    print("Log: \$message");
  }
}

class FileLogger implements LoggerInterface {
  @override
  void log(String message) {
    print("Logging to file: \$message");
  }
}

class ConsoleLogger implements LoggerInterface {
  @override
  void log(String message) {
    print("Logging to console: \$message");
  }
}

// 8. Mixin in Dart
mixin Flyable {
  void fly() {
    print("I can fly!");
  }
}

mixin Swimmable {
  void swim() {
    print("I can swim!");
  }
}

class Duck with Flyable, Swimmable {}
class Plane with Flyable {}

// 9. Factory Constructor
class Logger {
  static final Map<String, Logger> _cache = <String, Logger>{};
  final String name;

  factory Logger(String name) {
    if (_cache.containsKey(name)) {
      return _cache[name]!;
    } else {
      final logger = Logger._internal(name);
      _cache[name] = logger;
      return logger;
    }
  }

  Logger._internal(this.name);

  void log(String message) {
    print("[$name] \$message");
  }
}

// 10. Generic in Dart
class Box<T> {
  T content;
  Box(this.content);

  T getContent() {
    return content;
  }
}

void printList<E>(List<E> list) {
  for (var item in list) {
    print(item);
  }
}

void main() {
  // 1. Inheritance of Constructors
  var myCar = Car('Sedan');
  print(myCar.type);
  var sportsCar = Car.sportsCar();

  // 2. Super in Dart
  var myDog = Dog();
  myDog.makeSound();

  // 3. Polymorphism
  Shape myShape1 = Circle();
  Shape myShape2 = Square();
  myShape1.draw();
  myShape2.draw();

  // 4. Static
  print(MathUtils.PI);
  print(MathUtils.add(5, 3));

  // 5. Enum
  Day today = Day.wednesday;
  if (today == Day.wednesday) {
    print("It's hump day!");
  }
  print(Day.values);
  print(today.index);

  // 6. Abstract Class
  var myRefrigerator = Refrigerator();
  myRefrigerator.plugIn();
  myRefrigerator.turnOn();

  // 7. Interface in Dart
  LoggerInterface fileLogger = FileLogger();
  LoggerInterface consoleLogger = ConsoleLogger();
  fileLogger.log("This is a file log.");
  consoleLogger.log("This is a console log.");

  // 8. Mixin in Dart
  var myDuck = Duck();
  myDuck.fly();
  myDuck.swim();
  var myPlane = Plane();
  myPlane.fly();

  // 9. Factory Constructor
  var logger1 = Logger('App');
  var logger2 = Logger('App');
  var logger3 = Logger('Database');
  print(identical(logger1, logger2));
  print(identical(logger1, logger3));
  logger1.log("First message.");
  logger3.log("DB message.");

  // 10. Generic in Dart
  var intBox = Box<int>(123);
  print(intBox.getContent());
  var stringBox = Box<String>("Hello Generics");
  print(stringBox.getContent());
  List<String> names = ['Alice', 'Bob', 'Charlie'];
  printList(names);
}
