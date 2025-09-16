// dart_oop_examples.dart

// 1. Inheritance of Constructor
class Animal {
  Animal(String name) {
    print("Animal: \$name");
  }
}
class Dog extends Animal {
  Dog(String name) : super(name);
}

// 2. super keyword
class Parent {
  void greet() => print("Hello from Parent");
}
class Child extends Parent {
  void greet() {
    super.greet();
    print("Hello from Child");
  }
}

// 3. Polymorphism
class BaseAnimal {
  void speak() => print("Animal speaks");
}
class PolymorphicDog extends BaseAnimal {
  @override
  void speak() => print("Dog barks");
}

// 4. Static
class Counter {
  static int count = 0;
  static void increment() {
    count++;
    print(count);
  }
}

// 5. Enum
enum Status { loading, success, error }

// 6. Abstract Class
abstract class Shape {
  void draw();
}
class Circle extends Shape {
  void draw() => print("Drawing Circle");
}

// 7. Interface
class Printer {
  void printData() => print("Printing...");
}
class MyPrinter implements Printer {
  void printData() => print("MyPrinter prints...");
}

// 8. Mixin
mixin Logger {
  void log(String msg) => print("LOG: \$msg");
}
class File with Logger {}

// 9. Factory Constructor
class LoggerFactory {
  static final LoggerFactory _instance = LoggerFactory._internal();
  factory LoggerFactory() => _instance;
  LoggerFactory._internal();
}

// 10. Generic
class Box<T> {
  T value;
  Box(this.value);
}

void main() {
  print("1. Inheritance of Constructor:");
  Dog("Buddy");

  print("\n2. super keyword:");
  Child().greet();

  print("\n3. Polymorphism:");
  BaseAnimal animal = PolymorphicDog();
  animal.speak();

  print("\n4. Static:");
  Counter.increment();

  print("\n5. Enum:");
  Status current = Status.success;
  print("Status: \$current");

  print("\n6. Abstract Class:");
  Shape shape = Circle();
  shape.draw();

  print("\n7. Interface:");
  MyPrinter().printData();

  print("\n8. Mixin:");
  File().log("File opened");

  print("\n9. Factory Constructor:");
  var log1 = LoggerFactory();
  var log2 = LoggerFactory();
  print("Are both instances same? \${log1 == log2}");

  print("\n10. Generic:");
  var intBox = Box<int>(123);
  var strBox = Box<String>("Hello");
  print(intBox.value);
  print(strBox.value);
}
