import 'package:model/src/user_service.dart';
import 'package:model/src/user_service_impl.dart';

export 'package:model/src/user_service.dart';

class UserModel {
  final String name;

  UserModel({required this.name});
}

class Model {
  static void inject(
    void Function<T extends Object>(
      T Function() factoryFunc, {
      String? instanceName,
    })
    registerLazySingleton,
    T Function<T extends Object>({String? instanceName}) inject,
  ) {
    registerLazySingleton<UserService>(() => UserServiceImpl());
  }
}
