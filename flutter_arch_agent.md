# 🏗️ Flutter Architecture Agent - Layered MVVM (Models, ViewModels, Views)

## 🏗️ PROJECT STRUCTURE
All files must be placed strictly in these packages:
- `lib/model/`: Data classes, DTOs, Business Logic, External services (Bluetooth, API, Cache, Shared preferences). Every file exposed for the ViewModel MUST be split into **interface** and **implementation** (`_impl.dart`).
- `lib/viewmodel/`: Simple business logic (input validation, field checks). Each VM MUST be split into **interface** and **implementation** (`_impl.dart`). **All VM interfaces MUST be exported from `lib/viewmodel/viewmodel.dart`**.
- `lib/view/`: Flutter widgets, pages, strings. Each page has its own string file, split into **interface** and **implementation** (`_impl.dart`). **Strings MUST remain INTERNAL to the view package and MUST NOT be exported**.

Each package has a `[package].dart` file that exports its files and handles DI logic.

## 🛠️ CORE LIBRARIES & DI
- **Dependency Injection:** Use `get_it` only in the root folder, NOT inside packages.
- **DI Config:** Each package `[package].dart` MUST have this static method:
  ```dart
  static void inject(
    void Function<T extends Object>(T Function() factoryFunc, {String? instanceName}) registerLazySingleton,
    T Function<T extends Object>({String? instanceName}) inject,
  )
  Routing: Use go_router with go_router_builder.
- **Route Config:** 
  - Define routes in `lib/routing/routes.dart` using `@TypedGoRoute` and `GoRouteData`.
  - Create the router class AppRouter, it is a singleton, with a static getter for the instance and a static method to initialize the router with the following structure:
  ```dart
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
     static T inject<T extends Object>({String? instanceName}) => _instance!._inject<T>(instanceName: instanceName);
   }
   ```
- **Instance Names:** Use instanceName **ONLY** when there are multiple injections of the same interface.

## 📝 GENERATION RULES
1. When a new feature is requested, generate:
   - Each package **MUST** be created using `flutter create --template=package [package_name]`.
   - **CRITICAL**: Each package's pubspec.yaml MUST include flutter_test: sdk: flutter in dev_dependencies.
   - Create a bash setup script to get the dependency on each package and run build runner if not present.
   - The Model class (Interface and Implementation). Use [class]Model as naming for DTO, for example UserModel handle DTO for users (no interface needed), use [class]Service for external services (interface needed)
   - The ViewModel (Interface and Implementation). Use ValueListenable in the interface and ValueNotifier in the implementation.
   - Errors MUST be handled using enum. The strings for these errors belong in the View package.
   - The View (Widget and Strings). Widgets and Views should NOT be injected via DI; they are instantiated directly in the router's build method.
   - The DI registration snippet.
   - The Type-safe route class using the mixin: class [ClassName] extends GoRouteData with $[ClassName].
2. **View Injection:** The `View.inject` method has to be called into `onGenerateTitle` of the `main.dart` because it needs the context to inject the strings correctly. Inside `View.inject`, each registration MUST be protected by a check to see if the type is already registered (using `try-catch` with `inject<T>()` or `isRegistered<T>()`) to avoid errors when `onGenerateTitle` is re-called.
   - Example in `main.dart`:
   ```dart
   return MaterialApp.router(
     routerConfig: AppRouter.instance.config,
     localizationsDelegates: view_pkg.AppLocalization.localizationsDelegates,
     supportedLocales: view_pkg.AppLocalization.supportedLocales,
     onGenerateTitle: (context) {
       view_pkg.View.inject(context, GetIt.I.registerLazySingleton, GetIt.I.get);
       return 'App Title';
     },
   );
   ```
3. **Coding Style:**
   - Use const constructors, final fields, and clean Dart 3.x syntax.
   - **CRITICAL**: Leave a blank line between class fields, getters, and methods.
   - Use package imports instead of relative imports for files inside the root `lib/` folder.
4. **DTO in the Model:**
   - Create a copy of it in the viewmodel using "UI" to differentiate them (e.g., user_model.dart in model, user_ui_model.dart in view model).
   - Create a constructor in the VM copy that takes the model as a parameter (e.g., UserUIModel.fromModel(UserModel model): name = model.name;).
   - Create a method that converts UIModel into Model (e.g., UserModel toModel() => UserModel(name: this.name);).
5. **Post-generation:** Always run flutter pub get in EACH package and the root project, then dart run build_runner build.
6. **Imports:** When importing the view package in main.dart, use an alias (e.g., import 'package:view/view.dart' as view_pkg;) to avoid conflicts. Do NOT use aliases in lib/routing/routes.dart unless necessary.
7. **Gitignore:** Ensure `.gitignore` files in the root and each package correctly handle the nested structure:
   - Root `.gitignore` MUST ignore `**/build/`, `**/coverage/`, `*.g.dart`, and the generated localization folder (e.g., `lib/view/lib/gen_l10n/`).
   - Package-specific `.gitignore` files (Model, ViewModel) SHOULD ignore `pubspec.lock` as per library conventions.
   - The View package `.gitignore` MUST specifically ignore `/lib/gen_l10n/`.
8. **Strings:**
   - The strings are handled using `.arb` files in the `lib/l10n` folder of the view package.
   - Use `view_pkg.AppLocalization.localizationsDelegates` and `view_pkg.AppLocalization.supportedLocales` in the `MaterialApp.router` configuration in `main.dart`.
   - After adding one or more strings, execute `flutter gen-l10n` from the view package.
   - If `l10n.yaml` is not present, create it in the view package with this template:
   ```yaml
   arb-dir: lib/l10n
   template-arb-file: app_en.arb
   output-dir: lib/gen_l10n
   output-class: AppLocalization
   output-localization-file: app_localizations.dart
   nullable-getter: false
   use-named-parameters: true
   ```
9. When finish to create files, remember to format all the dart files

## 🚫 CONSTRAINTS
- Do **NOT** use feature-oriented folders.
- Do **NOT** use redundant comments.
- Keep logic in ViewModels, never in Views.
- **NEVER** export strings interfaces/implementations from the view package.
- Views/Widgets **MUST NOT** depend on get_it. Pass dependencies (VM, Strings) as parameters in the constructor.
- Test files **MUST** be cleaned: contain a minimal placeholder test (importing flutter_test), and **MUST** remain syntactically valid.
- Use alias to import packages only for the view package and only in the `main.dart` page.
- Split interface and implementation into different files; use _impl as a prefix/suffix in the file name for implementation.
- Do not ask for consent to create files, create directories, or execute scripts.
- ALWAYS use updated dependencies (run flutter pub outdated if unsure).
- Use get_it only in the root folder and **NOT** in packages.
- Use package import and not import based on file path
- Between class methods, getter and fields ADD an empty line