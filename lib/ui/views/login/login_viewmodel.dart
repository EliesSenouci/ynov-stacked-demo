import 'package:demo/app/app.locator.dart';
import 'package:demo/app/app.router.dart';
import 'package:demo/services/authentication_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class LoginViewModel extends BaseViewModel {
  final AuthenticationService authenticationService =
      locator<AuthenticationService>();
  final NavigationService navigationService = locator<NavigationService>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isEmailValid() {
    return true;
  }

  Future<void> login() async {
    if (!isEmailValid()) {
      return;
    }
    UserCredential? userCredential = await authenticationService.login(
        emailController.text, passwordController.text);
    if (userCredential == null) {
      print('Identifiants incorrects');
    } else {
      navigationService.replaceWithTodolistView();
    }
    notifyListeners();
  }
}
