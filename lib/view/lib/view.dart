import 'package:flutter/widgets.dart';
import 'package:view/gen_l10n/app_localizations.dart';
import 'package:view/src/user_page_strings.dart';
import 'package:view/src/user_page_strings_impl.dart';

export 'package:view/gen_l10n/app_localizations.dart';
export 'package:view/src/user_page.dart';
export 'package:view/src/user_page_strings.dart';

class View {
  static void inject(
    BuildContext context,
    void Function<T extends Object>(
      T Function() factoryFunc, {
      String? instanceName,
    })
    registerLazySingleton,
    T Function<T extends Object>({String? instanceName}) inject,
  ) {
    final localizations = AppLocalization.of(context);

    try {
      inject<UserPageStrings>();
    } catch (_) {
      registerLazySingleton<UserPageStrings>(
        () => UserPageStringsImpl(localizations),
      );
    }
  }
}
