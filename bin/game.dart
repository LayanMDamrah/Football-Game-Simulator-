import 'dart:math';
import 'team.dart';
import 'stadium.dart';
import 'judge.dart';
import 'commenter.dart';

class Game {
  Team teamA;
  Team teamB;
  Stadium stadium;
  Judge judge;

  Map<String, List<int>> payoffTable = {
    'Offensive': [5, 3, 4, 6, 7, 2],
    'Defensive': [7, 4, 6, 5, 3, 8],
    'Balanced': [6, 5, 7, 4, 6, 5],
    'Attack': [4, 6, 5, 7, 3, 4],
    'Pressing': [3, 7, 6, 5, 8, 2],
  };

  List<String> strategyOrder = [
    'Offensive',
    'Defensive',
    'Balanced',
    'Attack',
    'Pressing',
  ];

  Game({
    required this.teamA,
    required this.teamB,
    required this.stadium,
    required this.judge,
  });

  void simulate() {
    Commentator commentator = Commentator(name: 'Ahmad', experience: 10);
    commentator.announceMatch(teamA, teamB, stadium.name);

    int teamAPower =
        teamA.calculateTotalPlayerPower() +
        teamA.trainer.experience +
        getStrategyBonus(teamA.strategy, teamB.strategy) +
        Random().nextInt(10);

    int teamBPower =
        teamB.calculateTotalPlayerPower() +
        teamB.trainer.experience +
        getStrategyBonus(teamB.strategy, teamA.strategy) +
        Random().nextInt(10);

    commentator.announceTeamPower(teamA);
    commentator.announceTeamPower(teamB);

    String? cardA = judge.randomCardEvent(teamA.teamName);
    String? cardB = judge.randomCardEvent(teamB.teamName);

    if (cardA != null) commentator.announceCard(teamA.teamName, cardA);
    if (cardB != null) commentator.announceCard(teamB.teamName, cardB);

    if (teamAPower > teamBPower) {
      commentator.announceResult(teamA.teamName, teamB.teamName);
    } else if (teamBPower > teamAPower) {
      commentator.announceResult(teamB.teamName, teamA.teamName);
    } else {
      commentator.announceResult('', '', tie: true);
      commentator.announceExtraTime();
    }
  }

  int getStrategyBonus(String? strat, String? opponentStrat) {
    // start الفريق الي بدي احسبلو
    //opponentStrat الفريق الب الخصم
    if (strat == null || opponentStrat == null) return 0;
    int i = strategyOrder.indexOf(opponentStrat);
    if (payoffTable.containsKey(strat) && i != -1) {
      return payoffTable[strat]![i];
    }
    return 0;
  }
}
