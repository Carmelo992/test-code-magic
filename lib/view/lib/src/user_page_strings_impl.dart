import 'package:view/gen_l10n/app_localizations.dart';
import 'package:view/src/user_page_strings.dart';

class UserPageStringsImpl implements UserPageStrings {
  final AppLocalization _localizations;

  UserPageStringsImpl(this._localizations);

  @override
  String hello(String name) => _localizations.hello(name: name);

  @override
  String get fetchUser => _localizations.fetchUser;

  @override
  String get loading => _localizations.loading;
}
