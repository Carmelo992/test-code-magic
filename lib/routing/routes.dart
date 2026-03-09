import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:view/view.dart' as view_pkg;
import 'package:viewmodel/viewmodel.dart';

part 'routes.g.dart';

@TypedGoRoute<HomeRoute>(path: '/')
class HomeRoute extends GoRouteData with _$HomeRoute {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return view_pkg.UserPage(
      viewModel: AppRouter.inject<UserViewModel>(),
      strings: AppRouter.inject<view_pkg.UserPageStrings>(),
    );
  }
}

class AppRouter {
  static AppRouter? _instance;
  final GoRouter config;
  final T Function<T extends Object>({String? instanceName}) _inject;

  AppRouter._({
    required String? initialLocation,
    required Function(String route)? routeListener,
    required T Function<T extends Object>({String? instanceName}) inject,
    required Function(String name) pushScope,
    required Function(String name) popScope,
  }) : _inject = inject,
       config = GoRouter(
         initialLocation: initialLocation ?? '/',
         routes: $appRoutes,
       );

  static AppRouter initialize({
    String? initialLocation,
    Function(String route)? routeListener,
    required Function(String name) pushScope,
    required Function(String name) popScope,
    required T Function<T extends Object>({String? instanceName}) inject,
  }) {
    _instance ??= AppRouter._(
      initialLocation: initialLocation,
      routeListener: routeListener,
      inject: inject,
      pushScope: pushScope,
      popScope: popScope,
    );
    return _instance!;
  }

  static AppRouter get instance => _instance!;

  static T inject<T extends Object>({String? instanceName}) =>
      _instance!._inject<T>(instanceName: instanceName);
}
