void main() {
  /*int num1 = 1200;
  int num2 = 1000;
  int num3 = 150;

  if (num1 > num2 && num1 > num3) {
    print("Num1 is greater: i.e $num1");
  }
  if (num2 > num1 && num2 > num3) {
    print("Num2 is greater: i.e $num2");
  }
  if (num3 > num1 && num3 > num2) {
    print("Num3 is greater: i.e $num3");
  }*/

  /*var age = 22;
  assert(age != 22); //Uncaught Error: Assertion failed */

  //var age = 22;
  //assert(age == 22, 'Age should be 22');

  // Uncaught Error: Assertion failed: "Age should be 22"

  //increment and decrement operators in loops
  //for loop
  /*for (int i = 0; i < 10; i++) {
    print("Makinde");
  }

  for (int i = 1; i <= 10; i++) {
    print(i);
  }*/

  /*for (int i = 10; i >= 1; i--) {
    print(i);
  }

  for (int i = 10; i >= 1; --i) {
    print(i);
  }*/

  //for each loop
  /*List<String> singersname = ['Davido', 'Don Jazzy', 'Mr Abimbola', 'DJ YK'];
  singersname.forEach((names) => print(names));*/

  /*List<int> numbers = [1, 2, 3, 4, 5];

  int total = 0;

  numbers.forEach((num) => total = total + num);

  print("Total is $total.");

  double avg = total / (numbers.length);

  print("Average is $avg.");*/

  //for in loop
  /*List<String> footballplayers = ['Messi', 'Ronaldo', 'Neymar', 'Hazard'];
  for (String player in footballplayers) {
    print(player);
  }*/

  //while loop
  /*int i = 1;
  while (i <= 10) {
    print("Makinde");
    i++;
  }*/

  /*int j = 10;
  while (j >= 1) {
    print(j);
    j--;
  }*/

  //do while loop
  /*int i = 1;
  do {
    print(i);
    i++;
  } while (i <= 10);

  int j = 10;
  do {
    print(j);
    j--;
  } while (j >= 1);*/

  //break and continue statements
  /*for (int i = 1; i <= 10; i++) {
    if (i == 5) {
      break; // Exits the loop when i is 5
    }
    print(i);
  }*/

  //break statement
  /*for (int i = 1; i <= 10; i++) {
    if (i == 5) {
      break; // Exits the loop when i is 5
    }
    print(i);
  }

  for (int i = 10; i >= 1; i--) {
    if (i == 7) {
      break; // Exits the loop when i is 7
    }
    print(i);
  }*/

  // for (int i = 1; i <= 10; i++) {
  //   if (i > 10) {
  //     continue;
  //   }
  //   print(i);
  // }

  for (int i = 1; i <= 10; i++) {
    if (i < 5) {
      continue;
    }
    print(i);
  }
}
