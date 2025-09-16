void main() {
  /*int num1 = 6; //without decomal point
  double num2 = 5.5; //with decimal point
  num num3 = 2;
  num num4 = 4.5;

  //For Sum
  num sum = num1 + num2 + num3 + num4;*/

  //Printing data
  /*print("Num 1 is $num1");
  print("Num 2 is $num2");
  print("Num 3 is $num3");
  print("Num 4 is $num4");
  print("Sum is $sum");

  print(sum);

  print(num1);*/

  //Strings
  /*String tName = "Aptech";
  String address = "Mokola";

  //Printing values
  print("My training centre is $tName and it is located at $address.");
  //print("My training centre is " + tName + " and it is located at " + address + ".",);

  //Multi line string in dart
  //Multi line using single quotes
  String first = '''
We are
starting 
class now
''';
  //Multi line using double quotes
  String second = """
We are
starting
class now
""";

  //Printing information
  print("With single quotes : $first");
  print("With double quotes : $second");*/

  //String interpolation
  /*String name = "Tolani";
  int age = 100;
  double pi = 3.14;
  bool isStudent = true;

  //Printing using string interpolation
  print('$name is $age years old.');
  print('The value of pi is $pi.');
  print('Is $name a student? $isStudent');*/

  /*bool isenrolled = false;
  print("Enrolled Status: $isenrolled");

  List<String> names = ["Tolani", "Tolu", "Tola"];
  print("Values of names is $names");
  print("Value of name[0] is ${names[0]}");
  print("Value of name[1] is ${names[1]}");
  print("Value of name[2] is ${names[2]}");

  List<int> ages = [22, 21, 20];
  print("Values of ages is $ages");
  print("Value of age[0] is ${ages[0]}");
  print("Value of age[1] is ${ages[1]}");
  print("Value of age[2] is ${ages[2]}");*/

  /*Set<String> weekday = {"Sun", "Mon", "Tues", "Wed", "Thurs", "Fri", "Sat"};
  print(weekday);*/

  /*Map<String, String> myDetails = {
    'name': 'Jude',
    'address': 'USA',
    'fathername': 'Abraham',
  };

  //displaying the output
  print(myDetails['name']);
  print(myDetails['address']);
  print("My name is ${myDetails['fathername']} ${myDetails['name']}");*/
  //print("My name is" + fathername + " " + name);

  //num age = 25;
  //num name = "seun"; // This line will cause an error because 'name' is declared as num but assigned a String value
  //print(name); // This line will not execute due to the error above

  /*print(
  String heart = "❤️";
  Runes runes = heart.runes;
  print(runes); // This will print the Unicode code points of the heart emoji
  //Output: (128153)

    String.fromCharCode(128153),
  );*/ // This will convert the Unicode code points back to the heart emoji
  // This will print the heart emoji itself

  /*const pi = 3.14; // Using const for a constant value
  var pii = 4.23;

  print(
    "Value of PI IS $pi",
  ); // This will cause an error because 'pi' is declared as const and cannot be reassigned
  // Uncommenting the above line will result in an error because 'pi' is a constant and cannot be reassigned
  print("$pii");*/

  //Arithmetic Operations
  /*int num1 = 70;
  int num2 = 30;

  //performing arithmetic calculations
  int sum = num1 + num2;
  int diff = num1 - num2;
  int unaryMinus = -num1; //unary minus
  int mul = num1 * num2;
  double div = num1 / num2; //division
  int div2 = num1 ~/ num2; //integer division
  int mod = num1 % num2; //showing the remainder
  //int inc = num1++; //increment

  //printing the results
  print("The addition is $sum.");
  print("The subtraction is $diff.");
  print("The unary minus is $unaryMinus.");
  print("The multiplication is $mul.");
  print("The division is $div.");
  print("The integer division is $div2.");
  print("The modulus is $mod.");*/

  /*int num1 = 0;
  int num2 = 0;

  //performing increment and decrement operations

  //pre increment
  num2 = ++num1; //incrementing num1 by 1 and assigning it to num2
  print("The value of num2 is $num2");

  //reset value to 0
  num1 = 0;
  num2 = 0;

  //post increment
  num2 = num1++; //assigning num1 to num2 and then incrementing num1 by 1
  print("The value of num2 is $num2");*/

  String firstName = "Isaac";
  String lastName = "Newton";

  //using the + operator to concatenate strings
  print("My full name is " + firstName + " " + lastName + ".");
  //using string interpolation to concatenate strings
  print("My full name is $firstName $lastName.");
  //using the concat method to concatenate strings
  //print("My full name is " .concat(firstName) .concat(" ") .concat(lastName) .concat("."));
  //using the join method to concatenate strings
  List<String> parts = ["My", "full", "name", "is", firstName, lastName, "."];
  print(
    parts.join(" "),
  ); // This will join the list elements with a space in between
}
