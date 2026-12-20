// ignore_for_file: sort_child_properties_last

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:timer_counter/view_model.dart';
import 'package:timer_counter/views/edit_time_view.dart';

class EditRoundView extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModelProvider = ref.watch(viewModel);
    var timeSelected = viewModelProvider.workTime;
    var rounds = viewModelProvider.totalRounds;
    final double deviceHeight = MediaQuery.of(context).size.height;
    final double deviceWidth = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            // height: deviceHeight * 0.10,
            color: Colors.black,
            child: Center(
              child: Text(
                "Set Time",
                style: GoogleFonts.barlowCondensed(
                  fontSize: 50,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -3,
                  height: 1,
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            height: 150,
            width: deviceWidth / 1.5,
            child: CupertinoTimerPicker(
              backgroundColor: Colors.white,
              mode: CupertinoTimerPickerMode.ms,
              //initial time
              initialTimerDuration: Duration(
                seconds: viewModelProvider.workTime,
              ),
              onTimerDurationChanged: (Duration value) {
                print(value.inSeconds);
                timeSelected = value.inSeconds;
              },
            ),
          ),
          SizedBox(height: 30),
          Container(
            // height: deviceHeight * 0.10,
            color: Colors.black,
            child: Center(
              child: Text(
                "Set Rounds",
                style: GoogleFonts.barlowCondensed(
                  fontSize: 50,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -3,
                  height: 1,
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            height: 150,
            width: deviceWidth / 1.5,
            child: CupertinoPicker.builder(
              scrollController: FixedExtentScrollController(
                initialItem: viewModelProvider.totalRounds - 1,
              ),
              backgroundColor: Colors.white,
              itemExtent: 60,
              childCount: 99,
              itemBuilder: (context, index) {
                return Center(
                  child: Text(
                    "${index + 1}",
                    style: GoogleFonts.barlowCondensed(
                      fontSize: 50,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -3,
                      height: 1,
                    ),
                  ),
                );
              },
              onSelectedItemChanged: (index) {
                print(index + 1);
                rounds = index + 1;
              },
            ),
          ),
          SizedBox(height: 50),
          MaterialButton(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            onPressed: () {
              viewModelProvider.RoundsAndTimeTracker(timeSelected, rounds);
              context.pop();
            },
            height: 50,
            color: Color(0xffFF0000),
            child: Text("DONE"),
          ),
        ],
      ),
    );
  }
}
