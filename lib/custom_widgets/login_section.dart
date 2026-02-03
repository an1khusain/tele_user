import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:tele_user/utils/colors.dart';

import '../auth/auth_service.dart';

class LoginSection extends StatefulWidget {
  final VoidCallback onSuccess;
  final Function(String) onFailure;
  const LoginSection({super.key, required this.onSuccess, required this.onFailure});

  @override
  State<LoginSection> createState() => _LoginSectionState();
}

class _LoginSectionState extends State<LoginSection> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = .new();
  final TextEditingController passwordController = .new();
  bool isHidden = true;

  @override
  void initState() {
    emailController.text = '';
    passwordController.text = '';
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.email),
                labelText: 'Email Address'
              ),
              validator: (value) {
                if(value == null || value.isEmpty) {
                  return 'Provide a valid email address';
                }
                return null;
              },
            ),
            TextFormField(
              controller: passwordController,
              obscureText: isHidden,
              decoration: InputDecoration(
                  labelText: 'Password',
                prefixIcon: Icon(Icons.lock),
                suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isHidden = !isHidden;
                      });
                    },
                    icon: isHidden ? Icon(Icons.visibility_off) : Icon(Icons.visibility))
              ),
              validator: (value) {
                if(value == null || value.isEmpty) {
                  return 'Provide a valid password';
                }
                return null;
              },
            ),
            Align(
              alignment: AlignmentGeometry.centerRight,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kShrineBrown900,
                    foregroundColor: kShrineSurfaceWhite
                  ),
                    onPressed: _login,
                    child: Text('Sign In')),
              )
            )
          ],
        ),
      ),
    );
  }
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _login() async {
    if(_formKey.currentState!.validate()) {
      EasyLoading.show(status: 'Please Wait');
      final email = emailController.text;
      final password = passwordController.text;
      try {
        await AuthService.login(email, password);
        EasyLoading.dismiss();
        widget.onSuccess();
        textFieldClear();
        Get.toNamed('/dashboard');
      } on FirebaseException catch(error) {
        EasyLoading.dismiss();
        widget.onFailure(error.message!);
      }
    }
  }

  void textFieldClear() {
    emailController.clear();
    passwordController.clear();
  }
}
