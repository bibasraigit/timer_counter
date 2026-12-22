import 'package:material_ui/material_ui.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:timer_counter/components.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  BannerAd? _bannerAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();

    _bannerAd = BannerAd(
      size: AdSize.banner,
      // adUnitId: 'ca-app-pub-9970694124684445/6381713421',
      adUnitId: 'ca-app-pub-3940256099942544/9214589741',
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (!mounted) {
            ad.dispose();
            return;
          }

          setState(() {
            _isAdLoaded = true;
          });
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint('Banner ad failed: $error');
          ad.dispose();

          if (mounted) {
            setState(() {
              _bannerAd = null;
              _isAdLoaded = false;
            });
          }
        },
      ),
    );

    _bannerAd!.load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      // Existing timer layout unchanged.
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 1, child: PhaseBar()),

                Expanded(flex: 7, child: TimerView()),

                Expanded(
                  flex: 2,
                  child: Row(
                    children: [
                      Expanded(child: PrepareButton(route: "/time/prepare")),
                      Expanded(child: RoundButton(route: "/round")),
                      Expanded(child: BreakButton(route: "/time/break")),
                    ],
                  ),
                ),

                Expanded(
                  flex: 2,
                  child: Row(
                    children: [
                      Expanded(flex: 3, child: PlayButton()),
                      Expanded(flex: 1, child: ResetButton()),
                    ],
                  ),
                ),
              ],
            ),

            // Privacy Policy menu - top right
            Positioned(
              top: 0,
              right: 8,
              child: PopupMenuButton<String>(
                tooltip: 'More options',
                icon: const Icon(
                  Icons.more_vert,
                  color: Colors.white70,
                  size: 26,
                ),
                color: const Color(0xFF1E1F22),
                onSelected: (value) async {
                  if (value == 'privacy') {
                    final url = Uri.parse(
                      'https://bibasraigit.github.io/timer_counter/',
                    );

                    final opened = await launchUrl(
                      url,
                      mode: LaunchMode.externalApplication,
                    );

                    if (!opened && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Could not open Privacy Policy'),
                        ),
                      );
                    }
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem<String>(
                    value: 'privacy',
                    child: Text(
                      'Privacy Policy',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // Banner at bottom center, below the buttons.
      bottomNavigationBar: _isAdLoaded && _bannerAd != null
          ? SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 4),
                child: SizedBox(
                  height: _bannerAd!.size.height.toDouble(),
                  child: Center(
                    child: SizedBox(
                      width: _bannerAd!.size.width.toDouble(),
                      height: _bannerAd!.size.height.toDouble(),
                      child: AdWidget(ad: _bannerAd!),
                    ),
                  ),
                ),
              ),
            )
          : null,
    );
  }
}

// import 'package:cupertino_ui/cupertino_ui.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:flutter/src/widgets/framework.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:timer_counter/components.dart';
//
// class HomeView extends HookConsumerWidget {
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: SafeArea(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             //Phase
//             Expanded(flex: 1, child: PhaseBar()),
//
//             //Main timer
//             Expanded(flex: 7, child: TimerView()),
//
//             //Edit button x3
//             Expanded(
//               flex: 2,
//               child: Row(
//                 children: [
//                   Expanded(child: PrepareButton(route: "/time/prepare")),
//                   Expanded(child: RoundButton(route: "/round")),
//                   Expanded(child: BreakButton(route: "/time/break")),
//                 ],
//               ),
//             ),
//
//             //Start/Stop & Reset buttons
//             Expanded(
//               flex: 2,
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   //Start/Stop button
//                   Expanded(flex: 3, child: PlayButton()),
//                   //Restart Button
//                   Expanded(flex: 1, child: ResetButton()),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
