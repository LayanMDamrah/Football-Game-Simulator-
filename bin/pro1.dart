import 'dart:io';

import 'player.dart';
import 'trainer.dart';
import 'team.dart';
import 'stadium.dart';
import 'judge.dart';
import 'game.dart';

void main() {
  List<String> strategies = [
    'Offensive',
    'Defensive',
    'Balanced',
    'Attack',
    'Pressing',
  ];

  print('**** Create Team A ****');
  Team teamA = createTeam(strategies);

  print('\n**** Create Team B ****');
  Team teamB = createTeam(strategies);

  print('\n**** Create Stadium ****');
  Stadium stadium = Stadium.inputStadium();

  print('\n**** Create Judge ****');

  String judgeName = '';
  do {
    print('Enter Judge\'s name: ');
    judgeName = stdin.readLineSync()!.trim();
    if (judgeName.isEmpty || int.tryParse(judgeName) != null) {
      print('Invalid name, please enter letters only.');
    }
  } while (judgeName.isEmpty || int.tryParse(judgeName) != null);

  int judgeAge = 0;
  do {
    print('Enter Judge\'s age: ');
    String? ageInput = stdin.readLineSync();
    judgeAge = int.tryParse(ageInput ?? '') ?? 0;
    if (judgeAge <= 0) {
      print('Invalid input, enter a valid number for age.');
    }
  } while (judgeAge <= 0);

  String judgeNationality = '';
  do {
    print('Enter Judge\'s nationality: ');
    judgeNationality = stdin.readLineSync()!.trim();
    if (judgeNationality.isEmpty || int.tryParse(judgeNationality) != null) {
      print('Invalid nationality, please enter letters only.');
    }
  } while (judgeNationality.isEmpty || int.tryParse(judgeNationality) != null);

  Judge judge = Judge(
    name: judgeName,
    age: judgeAge,
    nationality: judgeNationality,
  );
  print('Judge $judgeName has been assigned to the match');

  print('\n**** Starting the Game Simulation ****');
  Game game = Game(teamA: teamA, teamB: teamB, stadium: stadium, judge: judge);
  game.simulate();
}

Team createTeam(List<String> strategies) {
  String teamName = '';
  do {
    print('Enter team name: ');
    teamName = stdin.readLineSync()!.trim();
    if (teamName.isEmpty || int.tryParse(teamName) != null) {
      print('Invalid name, please enter letters only.');
    }
  } while (teamName.isEmpty || int.tryParse(teamName) != null);

  print('\n**** Create Team $teamName ****');

  print('\nEnter trainer info:');
  Trainer trainer = Trainer.inputTrainer();

  int strategyIndex = 0;
  do {
    print('\nChoose team strategy:');
    for (int i = 0; i < strategies.length; i++) {
      print('${i + 1}. ${strategies[i]}');
    }
    print('Enter strategy number (1-${strategies.length}): ');
    String? index = stdin.readLineSync();
    strategyIndex = int.tryParse(index ?? '') ?? 0;
    if (strategyIndex < 1 || strategyIndex > strategies.length) {
      print('Invalid input, enter number between 1 and ${strategies.length}.');
    }
  } while (strategyIndex < 1 || strategyIndex > strategies.length);
  String strategy = strategies[strategyIndex - 1];

  int numPlayers = 0;
  do {
    print('Enter number of players (max 11): ');
    String? number = stdin.readLineSync();
    numPlayers = int.tryParse(number ?? '') ?? 0;
    if (numPlayers <= 0 || numPlayers > 11) {
      print('Invalid input, enter a number between 1 and 11.');
    }
  } while (numPlayers <= 0 || numPlayers > 11);

  List<Player> players = [];
  Set<int> usedJerseyNumbers = {};

  for (int i = 1; i <= numPlayers; i++) {
    print('\nEnter details for player #$i:');
    Player player = Player.inputPlayer(i, usedJerseyNumbers);
    usedJerseyNumbers.add(player.jerseyNumber);
    players.add(player);
  }

  return Team(
    teamName: teamName,
    trainer: trainer,
    players: players,
    strategy: strategy,
  );
}
