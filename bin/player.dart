import 'dart:io';
import 'dart:math';
import 'person.dart';

class Player extends Person {
  static Map<String, int> positionMinPower = {
    'Goalkeeper': 50,
    'Defender': 30,
    'Midfielder': 40,
    'Forward': 60,
  };

  String position;
  int id;
  int jerseyNumber;
  late int power;
  late int randomBonus;

  Player({
    required super.name,
    required super.age,
    required super.nationality,
    required this.position,
    required this.id,
    required this.jerseyNumber,
  }) {
    int minPower = positionMinPower[position] ?? 10;
    int maxPower = minPower + 40;
    power = minPower + Random().nextInt(maxPower - minPower + 1);
    randomBonus = Random().nextInt(20);
  }

  int get totalPower {
    return power + randomBonus;
  }

  @override
  String toString() {
    return 'Player: $name, Position: $position, Nationality: $nationality, Jersey: $jerseyNumber, Power: $power (+$randomBonus random bonus)';
  }

  static Player inputPlayer(int id, Set<int> usedNumbers) {
    String name;
    while (true) {
      print('Enter player #$id name:');
      name = (stdin.readLineSync() ?? '').trim();
      if (name.isEmpty || int.tryParse(name) != null) {
        print('Invalid name, please enter letters only.');
      } else {
        break;
      }
    }

    int age;
    while (true) {
      print('Enter player #$id age:');
      String? ageInput = stdin.readLineSync();
      age = int.tryParse(ageInput ?? '') ?? -1;
      if (age > 0) break;
      print('Invalid age, enter a positive number.');
    }

    print('Choose player #$id position:');
    List<String> positions = positionMinPower.keys.toList();
    for (int i = 0; i < positions.length; i++) {
      print('${i + 1}. ${positions[i]}');
    }

    int choice;
    while (true) {
      String? choiceInput = stdin.readLineSync();
      choice = int.tryParse(choiceInput ?? '') ?? -1;
      if (choice >= 1 && choice <= positions.length) break;
      print('Invalid choice, try again:');
    }
    String position = positions[choice - 1];

    String nationality;
    while (true) {
      print('Enter player #$id nationality:');
      nationality = (stdin.readLineSync() ?? '').trim();
      if (nationality.isEmpty || int.tryParse(nationality) != null) {
        print('Invalid nationality, please enter letters only.');
      } else {
        break;
      }
    }

    int jerseyNumber;
    while (true) {
      print('Enter player #$id jersey number:');
      String? numInput = stdin.readLineSync();
      jerseyNumber = int.tryParse(numInput ?? '') ?? -1;
      if (jerseyNumber > 0 && !usedNumbers.contains(jerseyNumber)) break;
      if (usedNumbers.contains(jerseyNumber)) {
        print('Jersey number already taken, choose another.');
      } else {
        print('Invalid jersey number, try again.');
      }
    }

    return Player(
      name: name,
      age: age,
      nationality: nationality,
      position: position,
      id: id,
      jerseyNumber: jerseyNumber,
    );
  }
}
