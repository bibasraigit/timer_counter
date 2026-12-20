import 'package:go_router/go_router.dart';
import 'package:timer_counter/views/edit_round_view.dart';
import 'package:timer_counter/views/edit_time_view.dart';
import 'package:timer_counter/views/home_view.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(path: "/", builder: ((context, state) => HomeView())),
    GoRoute(
      path: "/time/:mode",
      builder: ((context, state) =>
          EditTimeView(mode: state.pathParameters['mode']!)),
    ),
    GoRoute(path: "/round", builder: ((context, state) => EditRoundView())),
  ],
);
