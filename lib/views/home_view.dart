import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:timer_counter/components.dart';

class HomeView extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //Phase
            Expanded(flex: 2, child: PhaseBar()),

            //Main timer
            Expanded(flex: 6, child: TimerView()),

            //Edit button x3
            Expanded(
              flex: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  PrepareButton(route: "/time/prepare"),
                  RoundButton(route: "/round"),
                  BreakButton(route: "/time/break"),
                ],
              ),
            ),

            //Start/Stop & Reset buttons
            Expanded(
              flex: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  //Start/Stop button
                  Expanded(flex: 3, child: PlayButton()),
                  //Restart Button
                  Expanded(flex: 1, child: ResetButton()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
