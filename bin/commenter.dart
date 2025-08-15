import 'dart:math';
import 'team.dart';

class Commentator {
  String name;
  int experience;

  Commentator({required this.name, required this.experience});

  void announceMatch(Team teamA, Team teamB, String name) {
    print(
      '(Commentator) $name: Welcome to today\'s match between ${teamA.teamName} and ${teamB.teamName}',
    );
    print(
      'Expecting an exciting game with  strategies: Team ${teamA.teamName} :{teamA.strategy} vs Team ${teamB.teamName}: ${teamB.strategy}\n',
    );
  }

  void announceTeamPower(Team team) {
    int totalPower = team.calculateTotalPower();
    print(
      '(Commentator) $name: Team ${team.teamName} has a total power of $totalPower',
    );
  }

  void announceCard(String teamName, String cardColor) {
    print(
      '(Commentator) $name: Team A $cardColor card has been given to a player of $teamName',
    );
  }

  void announceResult(String winner, String loser, {bool tie = false}) {
    if (tie) {
      print('(Commentator) $name: The match ends in  tie');
    } else {
      print('(Commentator) $name: What a game $winner wins against $loser');
    }
  }

  void announceExtraTime() {
    print(
      '(Commentator) $name: The judge has decided to go into extra time due to  tie',
    );
  }

  void randomComment(String teamName) {
    List<String> comments = [
      'Look at that pass by $teamName',
      'What a save',
      'good attack from $teamName',
      'Team $teamName good defense',
    ];
    Random rand = Random();
    print('(Commentator) $name: ${comments[rand.nextInt(comments.length)]}');
  }
}
