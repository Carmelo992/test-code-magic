import 'package:flutter/foundation.dart';
import 'package:viewmodel/src/user_ui_model.dart';

abstract interface class UserViewModel {
  ValueListenable<UserUIModel?> get user;

  ValueListenable<bool> get isLoading;

  Future<void> fetchUser();
}
