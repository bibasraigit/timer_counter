// ignore_for_file: sort_child_properties_last

import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:timer_counter/view_model.dart';

class TimerView extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModelProvider = ref.watch(viewModel);
    // final double deviceHeight = MediaQuery.of(context).size.height;
    // int remainingSeconds = viewModelProvider.remainingSeconds;
    String minutes = (viewModelProvider.remainingSeconds ~/ 60)
        .toString()
        .padLeft(2, '0');
    String seconds = (viewModelProvider.remainingSeconds % 60)
        .toString()
        .padLeft(2, '0');

    return Container(
      color: Colors.black,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: FittedBox(
            fit: BoxFit.contain,
            child: Text(
              "$minutes:$seconds",
              maxLines: 1,
              style: GoogleFonts.barlowCondensed(
                fontSize: 200,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );

    // return Container(
    //   height: deviceHeight * 0.45,
    //   color: Colors.black,
    //   child: Center(
    //     child: Transform.scale(
    //       scaleX: 1.0,
    //       scaleY: 1.45,
    //       child: Text(
    //         "$minutes:$seconds",
    //         style: GoogleFonts.barlowCondensed(
    //           fontSize: 200,
    //           color: Colors.white,
    //           fontWeight: FontWeight.w400,
    //           letterSpacing: -3,
    //           height: 1,
    //         ),
    //       ),
    //     ),
    //   ),
    // );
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
            child: Text.rich(
              TextSpan(
                style: GoogleFonts.barlowCondensed(
                  color: Colors.white,
                  fontWeight: FontWeight.w200,
                ),
                children: [
                  const TextSpan(
                    text: 'Prepare\n',
                    style: TextStyle(fontSize: 22),
                  ),
                  TextSpan(
                    text: '${viewModelProvider.prepareTime}',
                    style: const TextStyle(fontSize: 50),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
              style: GoogleFonts.barlowCondensed(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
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

    final double deviceHeight = MediaQuery.of(context).size.height;
    final double deviceWidth = MediaQuery.of(context).size.width;
    return MaterialButton(
      height: deviceHeight * 0.16,
      minWidth: (deviceWidth - 5) / 3,
      elevation: 10,
      onPressed: () {
        context.push(route);
      },
      color: Color(0xff1E1F22),
      child: Text.rich(
        TextSpan(
          style: GoogleFonts.barlowCondensed(
            color: Colors.white,
            fontWeight: FontWeight.w200,
          ),
          children: [
            const TextSpan(
              text: 'Rounds Left\n',
              style: TextStyle(fontSize: 22),
            ),
            TextSpan(
              text: '${viewModelProvider.roundsLeft}',
              style: const TextStyle(fontSize: 50),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
      splashColor: Colors.grey,
    );
  }
}

class BreakButton extends HookConsumerWidget {
  final String route;
  const BreakButton({super.key, required this.route});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModelProvider = ref.watch(viewModel);

    final double deviceHeight = MediaQuery.of(context).size.height;
    final double deviceWidth = MediaQuery.of(context).size.width;
    return MaterialButton(
      height: deviceHeight * 0.16,
      minWidth: (deviceWidth - 5) / 3,
      elevation: 10,
      onPressed: () {
        context.push(route);
      },
      color: Color(0xff1E1F22),
      child: Text.rich(
        TextSpan(
          style: GoogleFonts.barlowCondensed(
            color: Colors.white,
            fontWeight: FontWeight.w200,
          ),
          children: [
            const TextSpan(text: 'Break\n', style: TextStyle(fontSize: 22)),
            TextSpan(
              text: '${viewModelProvider.breakTime}',
              style: const TextStyle(fontSize: 50),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
      // Text(
      //   viewModelProvider.breakTime.toString(),
      //   style: GoogleFonts.barlowCondensed(
      //     fontSize: 50,
      //     color: Colors.white,
      //     fontWeight: FontWeight.w200,
      //     letterSpacing: 1,
      //   ),
      // ),
      splashColor: Colors.grey,
    );
  }
}

class PlayButton extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModelProvider = ref.watch(viewModel);
    final double deviceHeight = MediaQuery.of(context).size.height;
    final double deviceWidth = MediaQuery.of(context).size.width;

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
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              viewModelProvider.isRunning ? "PAUSE" : "START",
              style: GoogleFonts.barlowCondensed(
                fontSize: 30,
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
    // return MaterialButton(
    //   height: deviceHeight * 0.14,
    //   minWidth: deviceWidth - 100,
    //   elevation: 10,
    //   onPressed: () {
    //     if (viewModelProvider.isRunning) {
    //       viewModelProvider.pauseCountdown();
    //     } else {
    //       // if (viewModelProvider.isPaused == true) {}
    //       viewModelProvider.startCountdown();
    //     }
    //   },
    //   color: Color(0xffFF0000),
    //   child: Text(
    //     viewModelProvider.isRunning ? "PAUSE" : "START",
    //     style: GoogleFonts.barlowCondensed(
    //       fontSize: 25,
    //       color: Colors.black,
    //       fontWeight: FontWeight.w600,
    //       letterSpacing: 1,
    //       height: 1,
    //     ),
    //   ),
    //   splashColor: Colors.grey,
    // );
  }
}

class ResetButton extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModelProvider = ref.watch(viewModel);
    final double deviceHeight = MediaQuery.of(context).size.height;
    final double deviceWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.all(3),
      child: SizedBox.expand(
        child: MaterialButton(
          color: const Color(0xff1E1F22),
          padding: const EdgeInsets.all(4),
          onPressed: viewModelProvider.reset,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              "RESET",
              style: GoogleFonts.barlowCondensed(
                fontSize: 25,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
    // return MaterialButton(
    //   height: deviceHeight * 0.14,
    //   minWidth: 95,
    //   elevation: 10,
    //   onPressed: () {
    //     viewModelProvider.reset();
    //   },
    //   color: Color(0xffFF0000),
    //   child: Text(
    //     "RESET",
    //     style: GoogleFonts.barlowCondensed(
    //       fontSize: 25,
    //       color: Colors.black,
    //       fontWeight: FontWeight.w600,
    //       letterSpacing: 1,
    //       height: 1,
    //     ),
    //   ),
    //   splashColor: Colors.grey,
    // );
  }
}

class PhaseBar extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModelProvider = ref.watch(viewModel);
    // final double deviceHeight = MediaQuery.of(context).size.height;
    return Container(
      width: double.infinity,
      color: Colors.black,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              viewModelProvider.phase,
              maxLines: 1,
              style: GoogleFonts.barlowCondensed(
                fontSize: 80,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );

    //return Container(
    //   height: deviceHeight * 0.14,
    //   color: Colors.black,
    //   child: Center(
    //     child: Text(
    //       viewModelProvider.phase,
    //       style: GoogleFonts.barlowCondensed(
    //         fontSize: 80,
    //         color: Colors.white,
    //         fontWeight: FontWeight.w500,
    //         letterSpacing: -3,
    //         height: 1,
    //       ),
    //     ),
    //   ),
    // );
  }
}
