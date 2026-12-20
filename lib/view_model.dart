import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/cupertino.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:logger/logger.dart';
import 'package:timer_counter/model.dart';

import 'dart:async';

final viewModel = ChangeNotifierProvider.autoDispose<ViewModel>(
  (ref) => ViewModel(),
);
var logger = Logger();

class ViewModel extends ChangeNotifier {
  final TimerModel _model = TimerModel(
    prepareTime: 5,
    workTime: 15,
    totalRounds: 2,
    roundsLeft: 2,
    breakTime: 10,
    remainingSeconds: 15,
    isRunning: false,
    isPaused: false,
    phase: "Prepare",
  );

  final Stopwatch _stopwatch = Stopwatch();
  Timer? _ticker;
  bool isBreak = false;

  int get remainingSeconds => _model.remainingSeconds;
  bool get isRunning => _model.isRunning;
  bool get isPaused => _model.isPaused;
  int get prepareTime => _model.prepareTime;
  int get workTime => _model.workTime;
  int get breakTime => _model.breakTime;
  int get totalRounds => _model.totalRounds;
  int get roundsLeft => _model.roundsLeft;
  String get phase => _model.phase;

  void PrepareTimeTracker(int time) {
    _model.prepareTime = time;
    notifyListeners();
  }

  void RoundsAndTimeTracker(int time, int rounds) {
    _model.workTime = time;
    _model.totalRounds = rounds;
    reset();
  }

  void BreakTimeTracker(int time) {
    _model.breakTime = time;
    notifyListeners();
  }

  void startCountdown() {
    if (_model.isRunning & !_model.isPaused) return;
    if (_model.isPaused == false) {
      _model.roundsLeft = _model.totalRounds;
    } else {
      logger.d("Rounds left ${_model.roundsLeft}");
      _model.phase = "Prepare";
    }
    isBreak = false;
    playPrepare();
    _startPhase(_model.prepareTime);
  }

  void _startPhase(int seconds) {
    _ticker?.cancel();
    _stopwatch
      ..stop()
      ..reset()
      ..start();
    _model.remainingSeconds = seconds;
    _model.isRunning = true;

    _ticker = Timer.periodic(
      const Duration(milliseconds: 100),
      (phase) => _updateCountdown(seconds),
    );

    notifyListeners();
  }

  void _updateCountdown(phase) {
    final totalMilliseconds = phase * 1000;
    final millisecondsLeft =
        (totalMilliseconds - _stopwatch.elapsedMilliseconds).clamp(
          0,
          totalMilliseconds,
        );
    final secondsLeft = (millisecondsLeft + 999) ~/ 1000;

    if (secondsLeft != _model.remainingSeconds) {
      _model.remainingSeconds = secondsLeft;
      if (secondsLeft == 2) {
        phaseEnd();
      }
      notifyListeners();
    }

    if (secondsLeft == 0) {
      if (_model.roundsLeft > 0) {
        if (isBreak == true) {
          _model.roundsLeft = _model.roundsLeft - 1;
          phase = _model.breakTime;
          _model.phase = "Break";
          playBreak();
        } else {
          phase = _model.workTime;
          // _model.phase =
          //     "Round ${(_model.totalRounds + 1 - _model.roundsLeft).toString()}/${_model.totalRounds}";
          playWork();
          _model.phase = "Work";
        }
        isBreak = !isBreak;
        _startPhase(phase);
      } else {
        playFinished();
        reset();
      }
    }
  }

  void pauseCountdown() {
    _ticker?.cancel();
    _stopwatch.stop();
    _model.isPaused = true;
    _model.isRunning = false;
    notifyListeners();
  }

  void reset() {
    _ticker?.cancel();
    _stopwatch
      ..stop()
      ..reset();
    _model.isRunning = false;
    _model.roundsLeft = _model.totalRounds;
    _model.remainingSeconds = _model.prepareTime;
    isBreak = false;
    _model.isPaused = false;
    _model.phase = "Prepare";

    notifyListeners();
  }

  final AudioPlayer _audioPlayer = AudioPlayer();

  Future<void> playFinished() async {
    await _audioPlayer.play(AssetSource('audio/finished.mp3'));
  }

  Future<void> playPrepare() async {
    await _audioPlayer.play(AssetSource('audio/prepare.mp3'));
  }

  Future<void> playWork() async {
    final beepFinished = _audioPlayer.onPlayerComplete.first;
    await _audioPlayer.play(AssetSource('audio/beep.mp3'));
    await beepFinished;
    await _audioPlayer.play(AssetSource('audio/work.mp3'));
  }

  Future<void> playBreak() async {
    final beepFinished = _audioPlayer.onPlayerComplete.first;
    await _audioPlayer.play(AssetSource('audio/beep.mp3'));
    await beepFinished;
    await _audioPlayer.play(AssetSource('audio/break.mp3'));
  }

  Future<void> phaseEnd() async {
    await _audioPlayer.play(AssetSource('audio/phase_end.mp3'));
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _stopwatch.stop();
    _audioPlayer.dispose();
    super.dispose();
  }
}
