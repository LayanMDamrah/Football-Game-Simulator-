import 'dart:math';
import 'Person.dart';

class Judge extends Person {
  late int experience;

  Judge({required super.name, required super.age, required super.nationality}) {
    experience = Random().nextInt(100);
  }

  void extraTime(int scoreA, int scoreB) {
    if (scoreA == scoreB) {
      print('Judge $name decides to go for extra time due to tie');
    } else {
      print('No extra time needed');
    }
  }

  String? randomCardEvent(String teamName) {
    Random cd = Random();
    int ch = cd.nextInt(100);
    if (ch < 20) {
      return 'yellow';
    } else if (ch < 25) {
      return 'red';
    } else {
      return null;
    }
  }
}
