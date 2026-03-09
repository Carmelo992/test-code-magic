import 'package:flutter/foundation.dart';
import 'package:model/model.dart';
import 'package:viewmodel/src/user_ui_model.dart';
import 'package:viewmodel/src/user_view_model.dart';

class UserViewModelImpl implements UserViewModel {
  final UserService _userService;

  @override
  final ValueNotifier<UserUIModel?> user = ValueNotifier(null);

  @override
  final ValueNotifier<bool> isLoading = ValueNotifier(false);

  UserViewModelImpl({required UserService userService})
    : _userService = userService;

  @override
  Future<void> fetchUser() async {
    isLoading.value = true;
    final userName = await _userService.getUserName();
    user.value = UserUIModel(name: userName);
    isLoading.value = false;
  }
}
