// ignore_for_file: sort_child_properties_last

import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:timer_counter/view_model.dart';

class PhaseBar extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModelProvider = ref.watch(viewModel);

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            viewModelProvider.phase.toUpperCase(),
            maxLines: 1,
            style: GoogleFonts.barlowCondensed(
              fontSize: 60,
              height: 1,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class TimerView extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModelProvider = ref.watch(viewModel);
    // final double deviceHeight = MediaQuery.of(context).size.height;

    String minutes = (viewModelProvider.remainingSeconds ~/ 60)
        .toString()
        .padLeft(2, '0');
    String seconds = (viewModelProvider.remainingSeconds % 60)
        .toString()
        .padLeft(2, '0');

    return Container(
      color: Colors.black,
      child: SizedBox.expand(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: FittedBox(
            fit: BoxFit.fill,
            child: Text(
              "$minutes:$seconds",
              maxLines: 1,
              style: GoogleFonts.barlowCondensed(
                fontSize: 200,
                color: Colors.white,
                fontWeight: FontWeight.w600,
                height: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PrepareButton extends HookConsumerWidget {
  final String route;
  const PrepareButton({super.key, required this.route});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModelProvider = ref.watch(viewModel);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: SizedBox.expand(
        child: MaterialButton(
          color: const Color(0xff1E1F22),
          elevation: 4,
          padding: const EdgeInsets.all(4),

          onPressed: () {
            context.push(route);
          },

          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "PREPARE",
                  style: GoogleFonts.barlowCondensed(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white70,
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        "${viewModelProvider.prepareTime}",
                        style: GoogleFonts.barlowCondensed(
                          fontSize: 70,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                    ),
                    Text(
                      "sec",
                      style: GoogleFonts.barlowCondensed(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          splashColor: Colors.grey,
        ),
      ),
    );
  }
}

class RoundButton extends HookConsumerWidget {
  final String route;
  const RoundButton({super.key, required this.route});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModelProvider = ref.watch(viewModel);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: SizedBox.expand(
        child: MaterialButton(
          color: const Color(0xff1E1F22),
          padding: const EdgeInsets.all(4),
          onPressed: () => context.push(route),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "ROUNDS LEFT",
                  style: GoogleFonts.barlowCondensed(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white70,
                  ),
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    "${viewModelProvider.roundsLeft}",
                    style: GoogleFonts.barlowCondensed(
                      fontSize: 76,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
          splashColor: Colors.grey,
        ),
      ),
    );
  }
}

class BreakButton extends HookConsumerWidget {
  final String route;
  const BreakButton({super.key, required this.route});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModelProvider = ref.watch(viewModel);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: SizedBox.expand(
        child: MaterialButton(
          color: const Color(0xff1E1F22),
          padding: const EdgeInsets.all(4),
          onPressed: () => context.push(route),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "BREAK",
                  style: GoogleFonts.barlowCondensed(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white70,
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        "${viewModelProvider.breakTime}",
                        style: GoogleFonts.barlowCondensed(
                          fontSize: 70,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                    ),
                    Text(
                      "sec",
                      style: GoogleFonts.barlowCondensed(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          splashColor: Colors.grey,
        ),
      ),
    );
  }
}

class PlayButton extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModelProvider = ref.watch(viewModel);

    return Padding(
      padding: const EdgeInsets.all(3),
      child: SizedBox.expand(
        child: MaterialButton(
          color: const Color(0xffFF0000),
          padding: const EdgeInsets.all(4),
          onPressed: () {
            if (viewModelProvider.isRunning) {
              viewModelProvider.pauseCountdown();
            } else {
              viewModelProvider.startCountdown();
            }
          },
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    viewModelProvider.isRunning
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 32,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    viewModelProvider.isRunning ? "PAUSE" : "START",
                    style: GoogleFonts.barlowCondensed(
                      fontSize: 34,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ResetButton extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModelProvider = ref.watch(viewModel);

    return Padding(
      padding: const EdgeInsets.all(3),
      child: SizedBox.expand(
        child: MaterialButton(
          color: const Color(0xff1E1F22),
          padding: const EdgeInsets.all(4),
          onPressed: viewModelProvider.reset,
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Text(
                  "RESET",
                  style: GoogleFonts.barlowCondensed(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
