// void main() {
//   print("First Operation");
//   print("Second Big Operation");
//   print("Third Operation");
//   print("Last Operation");
// }

//void main() {
// print("First Operation");
// Future.delayed(Duration(minutes: 1), () => print('Second Big Operation'));
// print("Third Operation");
// print("Last Operation");

//}

// function that returns a future
// Future<String> getUserName() async {
//   return Future.delayed(Duration(seconds: 2), () => 'Mark');
// }

// // main function
// void main() {
//   print("Start");
//   getUserName().then((value) => print(value));
//   print("End");
// }

// Add Date
void main() {
  DateTime myBirthday = DateTime.parse("1702-05-15");
  //myBirthday = myBirthday.add(Duration(days: 1));
  print("Year is " + myBirthday.year.toString());
  print("Month is " + myBirthday.month.toString());
  print("Day is " + myBirthday.day.toString());
}

// change day to 15 without removing anything
