import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:timer_counter/view_model.dart';

class EditTimeView extends HookConsumerWidget {
  final String mode;

  const EditTimeView({super.key, required this.mode});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModelProvider = ref.watch(viewModel);

    final initialTime = mode == "prepare"
        ? viewModelProvider.prepareTime
        : viewModelProvider.breakTime;

    final selectedTime = useState(initialTime);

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
                        mode == "prepare" ? "SET PREPARE" : "SET BREAK",
                        style: GoogleFonts.barlowCondensed(
                          fontSize: 42,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 24),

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
                          height: 216,
                          width: double.infinity,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: SizedBox(
                              width: 320,
                              height: 216,
                              child: CupertinoTimerPicker(
                                backgroundColor: Colors.black,
                                mode: CupertinoTimerPickerMode.ms,
                                initialTimerDuration: Duration(
                                  seconds: initialTime,
                                ),
                                onTimerDurationChanged: (value) {
                                  selectedTime.value = value.inSeconds;
                                },
                              ),
                            ),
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
            height: 60,
            width: double.infinity,
            child: MaterialButton(
              color: const Color(0xffFF0000),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              onPressed: () {
                if (mode == "prepare") {
                  viewModelProvider.PrepareTimeTracker(selectedTime.value);
                } else {
                  viewModelProvider.BreakTimeTracker(selectedTime.value);
                }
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

// import 'package:cupertino_ui/cupertino_ui.dart';
// import 'package:go_router/go_router.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:logger/web.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:timer_counter/view_model.dart';
//
// class EditTimeView extends HookConsumerWidget {
//   final String mode;
//   const EditTimeView({super.key, required this.mode});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final viewModelProvider = ref.watch(viewModel);
//     final double deviceHeight = MediaQuery.of(context).size.height;
//     var timeSelected = mode == "prepare"
//         ? viewModelProvider.prepareTime
//         : viewModelProvider.breakTime;
//     var logger = Logger();
//
//     return SafeArea(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             height: deviceHeight * 0.10,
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
//           CupertinoTimerPicker(
//             backgroundColor: Colors.white,
//             mode: CupertinoTimerPickerMode.ms,
//             initialTimerDuration: Duration(
//               seconds: mode == "prepare"
//                   ? viewModelProvider.prepareTime
//                   : viewModelProvider.breakTime,
//             ),
//             onTimerDurationChanged: (Duration value) {
//               logger.d(value.inSeconds);
//               timeSelected = value.inSeconds;
//             },
//           ),
//           SizedBox(height: 15),
//           MaterialButton(
//             onPressed: () {
//               if (mode == "prepare") {
//                 viewModelProvider.PrepareTimeTracker(timeSelected);
//               } else {
//                 viewModelProvider.BreakTimeTracker(timeSelected);
//               }
//               // switch (mode) {
//               //   case "prepare":
//               //     viewModelProvider.PrepareTimeTracker(timeSelected);
//               //   case "break":
//               //     viewModelProvider.BreakTimeTracker(timeSelected);
//               //   default:
//               //     viewModelProvider.RoundTimeTracker(timeSelected);
//               // }
//               // viewModelProvider.RoundTimeTracker(timeSelected);
//               context.pop();
//             },
//             height: 60,
//             color: Color(0xffFF0000),
//             child: Text("DONE"),
//           ),
//         ],
//       ),
//     );
//   }
// }
