//dart program to read from file
import 'dart:io';

/*void main() {
  //creating file object
  File file = File('test.txt');
  //read file
  String contents = file.readAsStringSync();
  //print file
  print(contents);
}*/

void main() {
  //open file
  File file = File('test.csv');
  //read file
  String contents = file.readAsStringSync();
  //split file using new line
  List<String> lines = contents.split('\n');
  //print file
  print('-----------------------------------------');
  for (var line in lines) {
    print(line);
  }
}
