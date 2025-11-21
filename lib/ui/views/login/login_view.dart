import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'login_viewmodel.dart';

class LoginView extends StackedView<LoginViewModel> {
  const LoginView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    LoginViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.only(left: 25.0, right: 25.0),
        child: Center(
            child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: viewModel.emailController),
            TextField(controller: viewModel.passwordController),
            const SizedBox(height: 20),
            ElevatedButton(
                onPressed: viewModel.login, child: const Text('Login')),
          ],
        )),
      ),
    );
  }

  @override
  LoginViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      LoginViewModel();
}
