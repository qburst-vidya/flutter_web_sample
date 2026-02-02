import 'package:flutter/widgets.dart';
import 'package:flutter_web_sample/config/app_route_path.dart';
import 'package:flutter_web_sample/features/login/view/login_view.dart';
import 'package:flutter_web_sample/features/responsive_home/view/responsive_home_view.dart';
import 'package:flutter_web_sample/util/error_view.dart';
import 'package:go_router/go_router.dart';

const String _home = '/home';
const String _login = '/login';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  initialLocation: _home,
  debugLogDiagnostics: true,
  navigatorKey: rootNavigatorKey,
  errorBuilder: (context, state) => ErrorView(),
  routes: [
    GoRoute(
      name: AppRoutePath.home,
      path: _home,
      builder: (context, state) => ResponsiveHome(),
    ),
    GoRoute(
      name: AppRoutePath.login,
      path: _login,
      builder: (context, state) => LoginView(),
    ),
  ],
);
