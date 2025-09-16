import 'dart:convert';

//// For Dart web, use the web package for DOM manipulation
import 'package:web/web.dart' as web;
//import 'dart:html';

void main() {
  final output = web.querySelector('#output');

  final List<Map<String, dynamic>> people = [
    {
      'name': 'Tolani',
      'age': 100,
      'skills': ['Dart', 'Flutter', 'Web'],
      'isDeveloper': true,
      'country': 'Nigeria',
      'email': 'bodtech@gmailcom',
      'experience': 2000,
    },
    {
      'name': 'Adeola',
      'age': 50,
      'skills': ['Python', 'AI', 'Data Science'],
      'isDeveloper': true,
      'country': 'Togo',
      'email': 'ada@gmail.com',
      'experience': 3,
    },
    {
      'name': 'James',
      'age': 90,
      'skills': ['JavaScript', 'React', 'Node.js'],
      'isDeveloper': false,
      'country': 'Ghana',
      'email': 'james05@yahoo.com',
      'experience': 7,
    },
  ];

  // Format each record separately
  final StringBuffer formattedOutput = StringBuffer();

  for (var person in people) {
    formattedOutput.writeln('Name: ${person['name']}');
    formattedOutput.writeln('Age: ${person['age']}');
    formattedOutput.writeln('Skills: ${person['skills'].join(', ')}');
    formattedOutput.writeln('Developer: ${person['isDeveloper']}');
    formattedOutput.writeln('Country: ${person['country']}');
    formattedOutput.writeln('Email: ${person['email']}');
    formattedOutput.writeln('Experience: ${person['experience']} years');
    formattedOutput.writeln('----------------------------------------\n');
  }

  // Display the output
  output?.text = formattedOutput.toString();
}
