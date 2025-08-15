import 'dart:io';
import 'dart:math';
import 'person.dart';

class Trainer extends Person {
  late int experience;
  String specialty;
  String prevClub;

  Trainer({
    required super.name,
    required this.specialty,
    required this.prevClub,
    required super.age,
    required super.nationality,
  }) {
    experience = Random().nextInt(100);
  }

  @override
  String toString() {
    return 'Trainer: $name, Experience: $experience, Specialty: $specialty, Previous Club: $prevClub';
  }

  static Trainer inputTrainer() {
    String name;
    while (true) {
      print('Enter trainer name:');
      name = (stdin.readLineSync() ?? '').trim();
      if (name.isEmpty || int.tryParse(name) != null) {
        // معناتو مش اسم حيكون اذا فاصي برحع ترو او ااذا عرف بحول ل لرقم
        print('Invalid name (letters only):');
      } else {
        break;
      }
    }

    int age;
    while (true) {
      print('Enter trainer age:');
      String? ageInput = stdin.readLineSync();
      age = int.tryParse(ageInput ?? '') ?? -1;
      if (age > 0) break;
      print('Invalid age enter(positive number): ');
    }

    String nationality;
    while (true) {
      print('Enter trainer nationality:');
      nationality = (stdin.readLineSync() ?? '').trim();
      if (nationality.isEmpty || int.tryParse(nationality) != null) {
        print('Invalid nationality(letters only):');
      } else {
        break;
      }
    }

    String specialty;
    while (true) {
      print('Enter trainer specialty:');
      specialty = (stdin.readLineSync() ?? '').trim();
      if (specialty.isEmpty || int.tryParse(specialty) != null) {
        print('Invalid specialty (letters only):');
      } else {
        break;
      }
    }

    String prevClub;
    while (true) {
      print('Enter previous club:');
      prevClub = (stdin.readLineSync() ?? '').trim();
      if (prevClub.isEmpty || int.tryParse(prevClub) != null) {
        print('Invalid previous club (letters only):');
      } else {
        break;
      }
    }

    return Trainer(
      name: name,
      age: age,
      nationality: nationality,
      specialty: specialty,
      prevClub: prevClub,
    );
  }
}
