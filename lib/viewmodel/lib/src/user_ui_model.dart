import 'package:model/model.dart';

class UserUIModel {
  final String name;

  UserUIModel({required this.name});

  UserUIModel.fromModel(UserModel model) : name = model.name;

  UserModel toModel() => UserModel(name: name);
}
