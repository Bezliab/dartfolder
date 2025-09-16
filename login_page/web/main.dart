import 'package:web/web.dart' as web;

import 'dart:html';

void main() {
  final form = querySelector('#login-form') as FormElement;
  final nameInput = querySelector('#name') as InputElement;
  final emailInput = querySelector('#email') as InputElement;
  final resultDiv = querySelector('#result') as DivElement;

  form.onSubmit.listen((event) {
    event.preventDefault();
    final name = nameInput.value?.trim() ?? '';
    final email = emailInput.value?.trim() ?? '';
    if (name.isNotEmpty && email.isNotEmpty) {
      resultDiv.text = 'Hello $name! Your email is $email.';
    } else {
      resultDiv.text = 'Please enter your name and email.';
    }
  });
}
