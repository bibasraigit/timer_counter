import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:timer_counter/view_model.dart';

class EditRoundView extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModelProvider = ref.watch(viewModel);

    final timeSelected = useState(viewModelProvider.workTime);
    final rounds = useState(viewModelProvider.totalRounds);

    final roundController = useFixedExtentScrollController(
      initialItem: viewModelProvider.totalRounds - 1,
    );

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "SET WORK TIME",
                        style: GoogleFonts.barlowCondensed(
                          fontSize: 40,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 14),

                      CupertinoTheme(
                        data: const CupertinoThemeData(
                          brightness: Brightness.dark,
                          textTheme: CupertinoTextThemeData(
                            pickerTextStyle: TextStyle(
                              fontSize: 28,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        child: SizedBox(
                          height: 210,
                          width: double.infinity,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: SizedBox(
                              width: 320,
                              height: 210,
                              child: CupertinoTimerPicker(
                                mode: CupertinoTimerPickerMode.ms,
                                backgroundColor: Colors.black,
                                initialTimerDuration: Duration(
                                  seconds: viewModelProvider.workTime,
                                ),
                                onTimerDurationChanged: (value) {
                                  timeSelected.value = value.inSeconds;
                                },
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 22),

                      const Divider(color: Color(0xFF37393E), thickness: 2),

                      const SizedBox(height: 22),
                      Text(
                        "SET ROUNDS",
                        style: GoogleFonts.barlowCondensed(
                          fontSize: 40,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 14),

                      SizedBox(
                        height: 111,
                        width: double.infinity,
                        child: CupertinoTheme(
                          data: const CupertinoThemeData(
                            brightness: Brightness.dark,
                          ),
                          child: CupertinoPicker.builder(
                            scrollController: roundController,
                            itemExtent: 56,
                            childCount: 99,
                            diameterRatio: 1.4,
                            onSelectedItemChanged: (index) {
                              rounds.value = index + 1;
                            },
                            itemBuilder: (context, index) {
                              return Center(
                                child: Text(
                                  "${index + 1}",
                                  style: GoogleFonts.barlowCondensed(
                                    fontSize: 50,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),

      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: SizedBox(
            height: 64,
            child: MaterialButton(
              color: const Color(0xffFF0000),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              onPressed: () {
                viewModelProvider.RoundsAndTimeTracker(
                  timeSelected.value,
                  rounds.value,
                );
                context.pop();
              },
              child: Text(
                "DONE",
                style: GoogleFonts.barlowCondensed(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// // ignore_for_file: sort_child_properties_last
//
// import 'package:cupertino_ui/cupertino_ui.dart';
// import 'package:go_router/go_router.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:timer_counter/view_model.dart';
// import 'package:timer_counter/views/edit_time_view.dart';
//
// class EditRoundView extends HookConsumerWidget {
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final viewModelProvider = ref.watch(viewModel);
//     var timeSelected = viewModelProvider.workTime;
//     var rounds = viewModelProvider.totalRounds;
//     final double deviceWidth = MediaQuery.of(context).size.width;
//     return SafeArea(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             // height: deviceHeight * 0.10,
//             color: Colors.black,
//             child: Center(
//               child: Text(
//                 "Set Time",
//                 style: GoogleFonts.barlowCondensed(
//                   fontSize: 50,
//                   color: Colors.white,
//                   fontWeight: FontWeight.w500,
//                   letterSpacing: -3,
//                   height: 1,
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(height: 20),
//           SizedBox(
//             height: 150,
//             width: deviceWidth / 1.5,
//             child: CupertinoTimerPicker(
//               backgroundColor: Colors.white,
//               mode: CupertinoTimerPickerMode.ms,
//               //initial time
//               initialTimerDuration: Duration(
//                 seconds: viewModelProvider.workTime,
//               ),
//               onTimerDurationChanged: (Duration value) {
//                 logger.d(value.inSeconds);
//                 timeSelected = value.inSeconds;
//               },
//             ),
//           ),
//           SizedBox(height: 30),
//           Container(
//             // height: deviceHeight * 0.10,
//             color: Colors.black,
//             child: Center(
//               child: Text(
//                 "Set Rounds",
//                 style: GoogleFonts.barlowCondensed(
//                   fontSize: 50,
//                   color: Colors.white,
//                   fontWeight: FontWeight.w500,
//                   letterSpacing: -3,
//                   height: 1,
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(height: 20),
//           SizedBox(
//             height: 150,
//             width: deviceWidth / 1.5,
//             child: CupertinoPicker.builder(
//               scrollController: FixedExtentScrollController(
//                 initialItem: viewModelProvider.totalRounds - 1,
//               ),
//               backgroundColor: Colors.white,
//               itemExtent: 60,
//               childCount: 99,
//               itemBuilder: (context, index) {
//                 return Center(
//                   child: Text(
//                     "${index + 1}",
//                     style: GoogleFonts.barlowCondensed(
//                       fontSize: 50,
//                       color: Colors.black,
//                       fontWeight: FontWeight.w500,
//                       letterSpacing: -3,
//                       height: 1,
//                     ),
//                   ),
//                 );
//               },
//               onSelectedItemChanged: (index) {
//                 print(index + 1);
//                 rounds = index + 1;
//               },
//             ),
//           ),
//           SizedBox(height: 50),
//           MaterialButton(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(10.0),
//             ),
//             onPressed: () {
//               viewModelProvider.RoundsAndTimeTracker(timeSelected, rounds);
//               context.pop();
//             },
//             height: 50,
//             color: Color(0xffFF0000),
//             child: Text("DONE"),
//           ),
//         ],
//       ),
//     );
//   }
// }
