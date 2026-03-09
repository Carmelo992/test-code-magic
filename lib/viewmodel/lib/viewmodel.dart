import 'package:model/model.dart';
import 'package:viewmodel/src/user_view_model.dart';
import 'package:viewmodel/src/user_view_model_impl.dart';

export 'package:viewmodel/src/user_ui_model.dart';
export 'package:viewmodel/src/user_view_model.dart';

class ViewModel {
  static void inject(
    void Function<T extends Object>(
      T Function() factoryFunc, {
      String? instanceName,
    })
    registerLazySingleton,
    T Function<T extends Object>({String? instanceName}) inject,
  ) {
    registerLazySingleton<UserViewModel>(
      () => UserViewModelImpl(userService: inject<UserService>()),
    );
  }
}
