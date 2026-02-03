import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:tele_user/auth/auth_service.dart';
import 'package:tele_user/controllers/user_controller.dart';
import 'package:tele_user/custom_widgets/login_section.dart';
import 'package:tele_user/custom_widgets/registration_section.dart';
import 'package:tele_user/models/user_address.dart';
import 'package:tele_user/pages/dashboard_page.dart';
import 'package:tele_user/utils/colors.dart';
import 'package:tele_user/utils/helper_functions.dart';

enum AuthChoice { login, registration }

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final UserController _userController = Get.put(UserController());
  AuthChoice _authChoice = AuthChoice.login;
  String _errorMsg = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ListView(
          padding: EdgeInsetsGeometry.all(24),
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(
                'Welcome, User',
                style: Theme.of(context).textTheme.headlineLarge,
                textAlign: TextAlign.center,
              ),
            ),
            SegmentedButton<AuthChoice>(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.resolveWith((states) {
                  if (states.contains(MaterialState.selected)) {
                    return kShrineBrown900;
                  }
                  return null;
                }),
                foregroundColor: MaterialStateColor.resolveWith((states) {
                  if (states.contains(MaterialState.selected)) {
                    return kShrineSurfaceWhite;
                  }
                  return kShrineBrown900;
                }),
                shape: MaterialStateProperty.resolveWith((states) {
                  return RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  );
                }),
              ),
              showSelectedIcon: false,
              segments: const [
                ButtonSegment<AuthChoice>(
                  value: AuthChoice.login,
                  label: Text('Login'),
                ),
                ButtonSegment<AuthChoice>(
                  value: AuthChoice.registration,
                  label: Text('Registration'),
                ),
              ],
              selected: {_authChoice},
              onSelectionChanged: (choice) {
                setState(() {
                  _authChoice = choice.first;
                });
              },
            ),
            Padding(
              padding: EdgeInsetsGeometry.all(12.0),
              child: Card(
                child: AnimatedCrossFade(
                  firstChild: LoginSection(
                    onSuccess: () {
                      showMsg(context, 'Login successfully');
                    },
                    onFailure: (error) {
                      _errorMsg = error;
                      showMsg(context, 'Failed Login');
                    },
                  ),
                  secondChild: RegistrationSection(
                    onSuccess: () {
                      showMsg(context, 'Registration successfully complete');
                    },
                    onFailure: (error) {
                      _errorMsg = error;
                      _errorMsg = '';

                      showMsg(context, 'Failed Registration');
                    },
                  ),
                  crossFadeState: _authChoice == AuthChoice.login
                      ? CrossFadeState.showFirst
                      : CrossFadeState.showSecond,
                  duration: const Duration(microseconds: 500),
                ),
              ),
            ),
            if (_errorMsg.isNotEmpty)
              Padding(
                padding: EdgeInsets.all(12),
                child: _errorMsg.isNotEmpty
                    ? Text(_errorMsg, style: TextStyle(fontSize: 20))
                    : null,
              ),
            Padding(
              padding: EdgeInsets.all(24),
              child: ElevatedButton.icon(
                onPressed: _signInWithGoogle,
                label: Text(
                  'Sign up with Google',
                  style: TextStyle(color: kShrineBrown900),
                ),
                icon: SizedBox(
                  height: 20,
                  width: 20,
                  child: Image.asset('assets/icons/google.png'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _signInWithGoogle() async {
    final credential = await AuthService.signInWithGoogle();
    final exist = await _userController.doesUserExist(credential.user!.uid);

    if (!exist) {
      EasyLoading.show(status: 'Please wait');
      _userController.addUser(
        user: credential.user!,
        name: credential.user!.displayName,
        phone: credential.user!.phoneNumber,
      );
    }
    if (EasyLoading.isShow) {
      EasyLoading.dismiss();
    }
    Get.toNamed('/dashboard');
  }
}
