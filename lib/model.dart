class TimerModel {
  int prepareTime;
  int workTime;
  int totalRounds;
  int roundsLeft;
  int breakTime;
  int remainingSeconds;
  bool isRunning;
  bool isPaused;
  String phase;

  TimerModel({
    required this.prepareTime,
    required this.workTime,
    required this.breakTime,
    required this.totalRounds,
    required this.roundsLeft,
    required this.remainingSeconds,
    required this.isRunning,
    required this.isPaused,
    required this.phase,
  });
}
