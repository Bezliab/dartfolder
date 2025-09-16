/*import 'package:web/web.dart' as web;

void main() {
  final now = DateTime.now();
  final element = web.document.querySelector('#output') as web.HTMLDivElement;
  element.text =
      'The time is ${now.hour}:${now.minute} '
      'and your Dart web app is running!';
} */

import 'dart:html';

void main() {
  querySelector('#output')?.text =
      '👋 Hello Class! This is just the beginning of Dart Web!';
}
