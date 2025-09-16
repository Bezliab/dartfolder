import 'dart:io';
import 'package:decimal/decimal.dart';

void main() {
  Decimal balance = Decimal.parse('5000.00');

  print('🏦 Welcome to Bezliab Bank CLI');
  print('----------------------------------------------');
  print('Your starting balance: \$${balance.toString()}\n');

  while (true) {
    print('Please choose an option:');
    print('1. Deposit');
    print('2. Withdraw');
    print('3. Check Balance');
    print('4. Exit');
    stdout.write('Enter choice: ');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        stdout.write('Enter deposit amount: ');
        String? amount = stdin.readLineSync();
        Decimal deposit = Decimal.parse(amount!);
        balance += deposit;
        print('✅ Deposited \$${deposit.toString()}');
        break;

      case '2':
        stdout.write('Enter withdrawal amount: ');
        String? amount = stdin.readLineSync();
        Decimal withdrawal = Decimal.parse(amount!);
        if (withdrawal > balance) {
          print('❌ Insufficient balance.');
        } else {
          balance -= withdrawal;
          print('✅ Withdrawn \$${withdrawal.toString()}');
        }
        break;

      case '3':
        print('💰 Current Balance: \$${balance.toString()}');
        break;

      case '4':
        print('👋 Thank you for using Bezliab Bank 🏦. Goodbye!');
        exit(0);

      default:
        print('⚠ Invalid option. Try again.');
    }
  }
}
