/*import 'dart:io'; // Required for input/output operations
import 'dart:math'; // Required for the 'pi' constant

// Define conversion factors to a base unit (meters)
// This map stores how many meters are in one unit of the key.
final Map<String, double> _supportedUnits = {
  'mm': 0.001, // 1 millimeter = 0.001 meters
  'cm': 0.01, // 1 centimeter = 0.01 meters
  'm': 1.0, // 1 meter = 1.0 meters (base unit)
  'km': 1000.0, // 1 kilometer = 1000.0 meters
  'in': 0.0254, // 1 inch = 0.0254 meters
  'ft': 0.3048, // 1 foot = 0.3048 meters
};

/// Converts a given value from a specified unit to meters.
/// Returns the converted value in meters, or null if the unit is not supported.
double? convertToMeters(double value, String unit) {
  if (_supportedUnits.containsKey(unit)) {
    return value * _supportedUnits[unit]!;
  }
  return null; // Indicate that the unit is not supported
}

/// Converts an area from square meters to square centimeters.
double convertSquareMetersToSquareCm(double areaInSquareMeters) {
  // 1 meter = 100 centimeters
  // 1 square meter = (100 cm) * (100 cm) = 10000 square centimeters
  return areaInSquareMeters * 10000.0;
}

/// Prompts the user for a dimension (e.g., length, width, radius) with its unit,
/// validates the input, converts it to meters, and returns the converted value.
/// This function will loop until valid input is provided.
double getDimension(String prompt, String dimensionName) {
  double? dimensionValue;

  // Loop indefinitely until valid input is received
  while (dimensionValue == null) {
    stdout.write('$prompt (e.g., 10cm, 5.2m): ');
    // Read user input and convert it to lowercase for case-insensitive unit matching.
    String? input = stdin.readLineSync()?.toLowerCase();

    // Check if input is null or empty
    if (input == null || input.isEmpty) {
      print('Error: Input cannot be empty. Please enter a value and unit.');
      continue; // Restart the loop for this dimension
    }

    // Use a regular expression to extract the number and the unit.
    // r'^(\d+\.?\d*)([a-zA-Z]+)$'
    // ^      : Start of the string
    // (\d+   : Group 1: One or more digits
    // \.?   : Optional decimal point
    // \d*)  : Zero or more digits after the decimal point
    // )      : End of Group 1 (the number)
    // ([a-zA-Z]+) : Group 2: One or more letters (the unit)
    // $      : End of the string
    RegExp exp = RegExp(r'^(\d+\.?\d*)([a-zA-Z]+)$');
    Match? match = exp.firstMatch(input);

    // Validate the format of the input using the regex match
    if (match == null || match.groupCount != 2) {
      print(
        'Error: Invalid format. Please enter as "valueunit" (e.g., "10cm").',
      );
      continue; // Restart the loop
    }

    try {
      // Parse the numerical value from the first captured group
      double value = double.parse(match.group(1)!);
      // Get the unit from the second captured group
      String unit = match.group(2)!;

      // Validate that the numerical value is not negative
      if (value < 0) {
        print(
          'Error: $dimensionName cannot be negative. Please enter a positive value.',
        );
        continue; // Restart the loop
      }

      // Convert the value to meters using the helper function
      double? converted = convertToMeters(value, unit);

      // Check if the unit was supported and conversion was successful
      if (converted == null) {
        print(
          'Error: Unsupported unit "$unit". Supported units: ${_supportedUnits.keys.join(', ')}.',
        );
        continue; // Restart the loop
      }

      // If all validations pass, assign the converted value and exit the loop
      dimensionValue = converted;
    } on FormatException {
      // Catch error if the numerical part cannot be parsed to a double
      print(
        'Error: Invalid number format. Please enter a valid numerical value.',
      );
      continue; // Restart the loop
    } catch (e) {
      // Catch any other unexpected errors during input processing
      print('An unexpected error occurred: $e');
      continue; // Restart the loop
    }
  }
  return dimensionValue; // Return the successfully obtained and converted dimension
}

void main() {
  // --- Calculate Area of a Rectangle ---
  print('--- Calculate Area of a Rectangle ---');

  // Get validated length from the user, looping until valid input is provided
  double length = getDimension('Enter the length of the rectangle', 'Length');

  // Get validated width from the user, looping until valid input is provided
  double width = getDimension('Enter the width of the rectangle', 'Width');

  // Calculate the area in square meters
  double rectangleAreaInMeters = length * width;
  // Convert the area to square centimeters for the final output
  double rectangleAreaInCm = convertSquareMetersToSquareCm(
    rectangleAreaInMeters,
  );
  print('The area of the rectangle is: $rectangleAreaInCm square centimeters');

  print('\n--- Calculate Area of a Circle ---');

  // Get validated radius from the user, looping until valid input is provided
  double radius = getDimension('Enter the radius of the circle', 'Radius');

  // Calculate the area in square meters
  double circleAreaInMeters = pi * radius * radius; // Formula: A = π * r^2
  // Convert the area to square centimeters for the final output
  double circleAreaInCm = convertSquareMetersToSquareCm(circleAreaInMeters);
  print('The area of the circle is: $circleAreaInCm square centimeters');
}*/

//Assignment: create a function that removes an element from a list after runtime from a list of user defined elements
// and prints the list before and after the removal.
//first accept elements from the user, then accept the element to be removed
/*import 'dart:io';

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
}*/

// This code defines a function to remove an element from a user-defined list and prints the list before and after the removal.
// It prompts the user to enter the number of elements, the elements themselves, and the element to be removed.

//code to read file from a specific directory on your system and print its contents
import 'dart:io';

void main() {
  readFileFromDirectory();
}

void readFileFromDirectory() {
  print("Enter the path of the file you want to read:");
  String? filePath = stdin.readLineSync();

  if (filePath == null || filePath.isEmpty) {
    print("Invalid file path.");
    return;
  }

  File file = File(filePath);

  if (!file.existsSync()) {
    print("File does not exist at the specified path.");
    return;
  }

  // Get the file extension
  String extension = file.uri.pathSegments.last.split('.').last.toLowerCase();

  try {
    if (extension == 'txt' ||
        extension == 'csv' ||
        extension == 'md' ||
        extension == 'json') {
      // Read as plain text
      String contents = file.readAsStringSync();
      print("Contents of the file:");
      print(contents);
    } else if (extension == 'docx' || extension == 'pdf') {
      print(
        "Reading .$extension files is not supported directly in this program.",
      );
      print(
        "Please convert the file to .txt or use a specialized package to extract text from .$extension files.",
      );
    } else {
      print("Unsupported file extension: .$extension");
      print("Supported extensions: txt, csv, md, json, docx, pdf");
    }
  } catch (e) {
    print("An error occurred while reading the file: $e");
  }
}
// This code now checks for txt, csv, md, json, docx, and pdf extensions.
// For docx and pdf, it informs the user that direct reading is not supported.