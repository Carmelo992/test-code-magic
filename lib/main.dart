import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:model/model.dart';
import 'package:viewmodel/viewmodel.dart';
import 'package:view/view.dart' as view_pkg;
import 'package:test_code_magic/routing/routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Model Injection
  Model.inject(GetIt.I.registerLazySingleton, GetIt.I.get);

  // ViewModel Injection
  ViewModel.inject(GetIt.I.registerLazySingleton, GetIt.I.get);

  // Router Initialization
  AppRouter.initialize(
    inject: GetIt.I.get,
    pushScope: (name) {},
    popScope: (name) {},
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.instance.config,
      localizationsDelegates: view_pkg.AppLocalization.localizationsDelegates,
      supportedLocales: view_pkg.AppLocalization.supportedLocales,
      onGenerateTitle: (context) {
        view_pkg.View.inject(
          context,
          GetIt.I.registerLazySingleton,
          GetIt.I.get,
        );
        return 'Test Code Magic';
      },
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
    );
  }
}
