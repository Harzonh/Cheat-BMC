import 'dart:io';

import 'dart:io';

// void main() {
//     stdout.write('Enter your name: ');
//     String? name = stdin.readLineSync();

//     print('Hello, $name');

// }
// void main() {
//     stdout.write('Enter your name: ');
//     String? name = stdin.readLineSync();

//     if (name != null && name.isNotEmpty) {
//         print('Nice to meet you, $name');
//     } else {
//         print('you did not enter valid name');
//     }
// }

// void main() {
//     stdout.write('Enter String: ');
//     String? input = stdin.readLineSync();

//     if (input !=null) {
//         int number = int.parse(input);
//         print("you Entered: $number");
//     } else {
//         print ("no input received");
//     }
// }

// void main() {
//     stdout.write('Enter your age:');
//     String? ageInput = stdin.readLineSync();

//     if (ageInput != null) {
//         int? age = int.tryParse(ageInput);
//         if (age !=null) {
//             print('you are $age years old');
//         } else {
//             print('Invalid age, please enter a number');
//         }
//     } else {
//         print('No input received');
//     }
// }

// void main() {
//     stdout.write('Enter a Decimal number:');
//     String? input = stdin.readLineSync();

//     if (input !=null) {
//         double? value = double.tryParse(input);
//         if (value != null) {
//             print ('you entered: $value');
//         } else {
//             print('that was not a valid Decimal number');
//         }
//     }
// 

// void main() {
//     stdout.write('Enter a 1st number:');
//     String? aInput = stdin.readLineSync();

//     stdout.write('Enter a 2nd number:');
//     String? bInput = stdin.readLineSync();

//     if (aInput == null || bInput == null) {
//         print('Missing Input');
//         return;
//     }

//     double? a = double.tryParse(aInput);
//     double? b = double.tryParse(bInput);

//     if (a == null || b == null) {
//         print('Enter a valid number');
//         return;
//     }

//     double sum = a + b;
//     print('Sum = $sum');
// }

// void main() {
//     stdout.write('Enter a 1st number:');
//     String? a = stdin.readLineSync();

//     stdout.write('Enter a 2nd number:');
//     String? b = stdin.readLineSync();

//     if (a == null || b == null) {
//         print('invalid Input');
//         return;
//     }
//     }

//     stdout.write('Choose an operator (+, -, *, /)');
//     String? op stdin.readLineSync();

//     if (op == '+') {
//         print('Result: ${a + b}');
//     } else if (op == '-') {
//         print('Result: ${a + b}');
//     } else if (op == '*') {
//         print('Result: ${a + b}');
//     } else if (op == '/') {
//         if (b == 0) {

//     } else {
//         print('Result: ${a / b}');
//         }      
//     } else {
//         print('Unknown namba');
//     }

// void main () {
//     stdout.write('Enter your age: ');
//     String? input = stdin.readLineSync();

//     int? age = int.tryParse(input ?? ' ');
//     if (age == null) {
//         print('Pls enter a valid number');
//         return;
//     }

//     if (age >=10 && age <=120) {
//         print('you are eligible to vote');
//     } else if ( age <18 && age > 0) {
//         print(' you not yet eligible to vote');
//     } else {
//         print('Age value is not realistic');
//     }
// }

// void main() {
//     stdout.write('Enter a String value');
//     double? value = double.tryParse(stdin.readLineSync() ?? ' ');

//     if (value == null) {
//         print('Invalid numbers');
//         return;
//     }

//     value += 10;
//     value *= 2;
//     value /= 10;

//     print('After operation, value =$value');
// }

// void main() {
//     stdout.write('how many numbers will you enter: ');
//     int? count = int.tryParse(stdin.readLineSync() ?? ' ');

//     if (count == null || count <= 0) {
//         return;
//     }

//     List<int> numbers = [];

//     for (int i = 0; i < count; i++) {
//         stdout.write('Enter a number ${i + 1}: ');
//         int? n = int.tryParse(stdin.readLineSync() ?? ' ');

//         if (n == null) {
//             print(' Invalid Number, using 0');
//             n = 0;
//         }
//         numbers.add(n);
//     }

//     int sum = 0;
//     for (int n in numbers) {
//         sum += n;
//     }
//     double average = sum / numbers.length;
//     print('Sum; $sum');
//     print('Average: $average');
//     print('Numbers: $numbers');
// }


void main() {
    bool running = true;

    while(running) {
        print('====Simple Menu====');
        print('1. Greet User');
        print('2. Add two numbers ');
        print('3. Exit');

        stdout.write('Choose an Option: ');

        String? choice = stdin.readLineSync();

        switch (choice) {
            case '1':
            greetUser();
            break;
            case '2':
            addTwoNumbers();
            break;
            case '3':
            running = false;
            print('Goodbye!');
            break;
            default:
            print('Invalid Option');
        }
    }
}

void greetUser() {
    stdout.write('Enter your name? ');

    String? name = stdin.readLineSync();

    if (name != null && name.isNotEmpty) {
        print('Nice to meet you, $name');
    } else {
        print('You did not enter a valid name');
    }

    stdout.write('How old are you $name? ');
    String? ageInput = stdin.readLineSync();

    if (ageInput != null) {
        int? age = int.tryParse(ageInput);
        if (age != null) {
            print('Hello $name, you are $age years old');
        }else {
            print('Invalid age, please enter a number');
        }
    }else {
        print('No inpout received');
    }
}

void addTwoNumbers() {
    stdout.write('Enter a 1st number: ');
    String? aInput = stdin.readLineSync();

    stdout.write('Enter a 2nd number: ');
    String? bInput = stdin.readLineSync();

    if (aInput == null || bInput == null) {
        print('Missing Input');
        return;
    }

    double? a = double.tryParse(aInput);
    double? b = double.tryParse(bInput);

    if (a == null || b == null) {
        print('Enter a valid number: ');
        return;
    }

    double sum = a + b;
    print('Sum = $sum');
}