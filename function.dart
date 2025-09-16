/*void printName() {
  print("My name is Isaac. I am a Software Engineer.");
}

//main function
void main() {
  printName();
}*/

//parameter
/*void add(int num1, int num2) {
  int sum = num1 + num2;
  print("The sum is $sum");
}

void main() {
  add(10, 20);
}*/

/*void main() {
  printName();
}

void printName() {
  print("My name is Isaac.");
}*/

/*void main() {
  String name = primeMinisterName();
  print("The Name from function is $name.");
}

String primeMinisterName() {
  //If you replace String with void, you will get "Error: Can't return a value from a void function."
  return "Mike";
}*/

/*int add(int a, float b) {
  int sum = a + b;
  return sum;
}

void main() {
  int num1 = 10;
  int num2 = 20;

  int total = add(num1, num2);
  print("The sum is $total.");
}*/

//Anonymous function  --- when we remove only the function name
/*void main() {
  const fruits = ["Appla", "Mango", "Banana", "Orange"];

  fruits.forEach((fruit) {
    print(fruit);
  });
}*/

/*void main() {
  //Anonymous function - this is when you remove only the function name
  var cube = (int number) {
    return (number * number * number);
  };

  print("The cube of 2 is ${cube(2)}");
  print("The cube of 3 is ${cube(3)}");
}*/

//import 'dart:math' as math;
//arrow function that calculates interest
/*double calculateInterest(double principal, double rate, double time) =>
    principal * rate * time / 100;

void main() {
  double principal = 4979797979797997.5555555555555555555555;
  // Using a large number for principal to demonstrate precision
  double time = 3;
  double rate = 3;

  double result = calculateInterest(principal, rate, time);
  print("The simple interest is $result");
}*/

/*import 'dart:math';

void main() {
  Random random = new Random();
  int randomNumber = random.nextInt(10); // from 0 to 9 included
  print("Generated Random Number Between 0 to 9: $randomNumber");

  int randomNumber2 = random.nextInt(10) + 1; // from 1 to 10 included
  print("Generated Random Number Between 1 to 10: $randomNumber2");
}*/

/*void main() {
  var list = [10, 20, 30, 40, 50];
  print("List before removing element : ${list}");
  list.remove(30);
  print("List after removing element : ${list}");
}*/

//Assignment: create a function that removes an element from a list after runtime from a list of user defined elements
// and prints the list before and after the removal.
//first accept elements from the user, then accept the element to be removed
import 'dart:io';

void main() {
  removeElementFromList();
}

void removeElementFromList() {
  List<String> elements = [];
  print("Enter the number of elements you want to add to the list:");
  int n = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < n; i++) {
    print("Enter element ${i + 1}:");
    String element = stdin.readLineSync()!;
    elements.add(element);
  }

  print("List before removing element: $elements");

  print("Enter the element you want to remove:");
  String elementToRemove = stdin.readLineSync()!;

  if (elements.remove(elementToRemove)) {
    print("Element '$elementToRemove' removed successfully.");
  } else {
    print("Element '$elementToRemove' not found in the list.");
  }

  print("List after removing element: $elements");
}
