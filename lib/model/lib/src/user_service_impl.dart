import 'package:model/src/user_service.dart';

class UserServiceImpl implements UserService {
  @override
  Future<String> getUserName() async {
    return 'Gemini CLI User';
  }
}
