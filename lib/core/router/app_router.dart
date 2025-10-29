import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_scholar/core/router/route_names.dart';
import 'package:todo_scholar/core/utils/custom_transition_page.dart';
import 'package:todo_scholar/features/todo/presentation/pages/add_task_screen.dart';
import 'package:todo_scholar/features/todo/presentation/pages/home_screen.dart';
import 'package:todo_scholar/features/todo/presentation/pages/task_view_screen.dart';

import '../../features/onboarding/presentation/onboarding_screen.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/onboarding',
  routes: <RouteBase>[
    //! Splash Screen with Fade

    //! Login Screen with Slide from Right
    GoRoute(
      path: '/onboarding',
      name: RouteNames.onBoarding,
      pageBuilder: (context, state) => customBuildTransitionPage(
        child: const OnboardingScreen(),
        state: state,
        type: TransitionType.slideFromRight,
      ),
    ),

    //! Home Screen (Cupertino)
    GoRoute(
      path: '/home',
      name: RouteNames.home,
      pageBuilder: (context, state) => customBuildTransitionPage(
        duration: const Duration(milliseconds: 250),
        child: const HomeScreen(),
        state: state,
        type: TransitionType.scale,
      ),
      routes: [
        GoRoute(
          path: '/task_view/:item_id',
          name: RouteNames.taskView,
          
          pageBuilder: (context, state) {
            final id=state.pathParameters['item_id'];
            return customBuildTransitionPage(
              duration: const Duration(milliseconds: 250),
              child: TaskViewScreen(itemId: id??'',),
              state: state,
              type: TransitionType.scale,
            );
          },
        ),
        GoRoute(
          path: '/add_task',
          name: RouteNames.addTask,
          pageBuilder: (context, state) {
            return customBuildTransitionPage(
              duration: const Duration(milliseconds: 250),
              child: const AddTaskScreen(),
              state: state,
              type: TransitionType.scale,
            );
          },
        ),
      ],
    ),
  ],
);
