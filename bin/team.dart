import 'dart:io';

import 'player.dart';
import 'trainer.dart';

class Team {
  String teamName;
  Trainer trainer;
  List<Player> players;
  String strategy;

  Team({
    required this.teamName,
    required this.trainer,
    required this.players,
    required this.strategy,
  });

  int calculateTotalPlayerPower() {
    int sum = 0;
    for (int i = 0; i < players.length; i++) {
      sum += players[i].totalPower;
    }
    return sum;
  }

  int calculateTotalPower() {
    return calculateTotalPlayerPower() + trainer.experience;
  }

  static Team inputTeam(List<String> strategies) {
    print('Enter team name:');
    String name = stdin.readLineSync()!;

    Trainer trainer = Trainer.inputTrainer();

    print('Choose team strategy by number:');
    for (int i = 0; i < strategies.length; i++) {
      print('${i + 1}: ${strategies[i]}');
    }
    int choice = int.parse(stdin.readLineSync()!);
    String strategy = strategies[choice - 1];

    print('Enter number of players (max 11):');
    int numPlayers = int.parse(stdin.readLineSync()!);

    Set<int> usedJerseyNumbers = {};
    List<Player> players = [];

    for (int i = 1; i <= numPlayers; i++) {
      Player player = Player.inputPlayer(i, usedJerseyNumbers);
      usedJerseyNumbers.add(player.jerseyNumber);
      players.add(player);
    }

    return Team(
      teamName: name,
      trainer: trainer,
      players: players,
      strategy: strategy,
    );
  }

  @override
  String toString() {
    return 'Team: $teamName\nTrainer: $trainer\nStrategy: $strategy\nPlayers:\n${players.join('\n')}';
  }
}
