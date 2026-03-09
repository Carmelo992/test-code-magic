import 'package:flutter/material.dart';
import 'package:viewmodel/viewmodel.dart';
import 'package:view/src/user_page_strings.dart';

class UserPage extends StatelessWidget {
  final UserViewModel viewModel;
  final UserPageStrings strings;

  const UserPage({super.key, required this.viewModel, required this.strings});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Test Code Magic')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ValueListenableBuilder<bool>(
              valueListenable: viewModel.isLoading,
              builder: (context, isLoading, _) {
                if (isLoading) return Text(strings.loading);
                return ValueListenableBuilder<UserUIModel?>(
                  valueListenable: viewModel.user,
                  builder: (context, user, _) {
                    if (user == null) return const SizedBox.shrink();
                    return Text(strings.hello(user.name));
                  },
                );
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: viewModel.fetchUser,
              child: Text(strings.fetchUser),
            ),
          ],
        ),
      ),
    );
  }
}
