import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:tele_user/auth/auth_service.dart';
import 'package:tele_user/controllers/user_controller.dart';
import 'package:tele_user/models/app_user.dart';
import 'package:tele_user/models/user_address.dart';

import '../utils/colors.dart';

class RegistrationSection extends StatefulWidget {
  final VoidCallback onSuccess;
  final Function(String) onFailure;
  const RegistrationSection({super.key, required this.onSuccess, required this.onFailure});

  @override
  State<RegistrationSection> createState() => _RegistrationSectionState();
}

class _RegistrationSectionState extends State<RegistrationSection> {
  final UserController _userController = Get.put(UserController());
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = .new();
  final TextEditingController passwordController = .new();
  final TextEditingController phoneController = .new();
  final TextEditingController nameController = .new();
  final TextEditingController streetController = .new();
  final TextEditingController cityController = .new();
  final TextEditingController postalController = .new();
  bool isHidden = true;

  @override
  void initState() {
    emailController.text = '';
    passwordController.text = '';
    nameController.text = '';
    phoneController.text = '';
    streetController.text = '';
    cityController.text = '';
    postalController.text = '';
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
              controller: nameController,
              decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person),
                  labelText: 'Enter your name'
              ),
              validator: (value) {
                return null;
              },
            ),
            TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email),
                  labelText: 'Email Address *(required)'
              ),
              validator: (value) {
                if(value == null || value.isEmpty) {
                  return 'Provide a valid email address';
                }
                return null;
              },
            ),
            TextFormField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                  prefixIcon: Icon(Icons.call),
                  labelText: 'Phone number'
              ),
              validator: (value) {
                return null;
              },
            ),
            TextFormField(
              controller: streetController,
              decoration: InputDecoration(
                  prefixIcon: Icon(Icons.streetview),
                  labelText: 'Street Address'
              ),
              validator: (value) {
                return null;
              },
            ),
            TextFormField(
              controller: cityController,
              decoration: InputDecoration(
                  prefixIcon: Icon(Icons.location_city),
                  labelText: 'City'
              ),
              validator: (value) {
                return null;
              },
            ),
            TextFormField(
              controller: postalController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                  prefixIcon: Icon(Icons.code),
                  labelText: 'Postal code'
              ),
              validator: (value) {
                return null;
              },
            ),
            TextFormField(
              controller: passwordController,
              obscureText: isHidden,
              decoration: InputDecoration(
                  labelText: 'Password *(required)',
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
                      onPressed: _registration,
                      child: Text('Sign Up')),
                )
            )
          ],
        ),
      ),
    );
  }

  void _registration() async {
    if(_formKey.currentState!.validate()) {
      EasyLoading.show(status: 'Please Wait');
      final name = nameController.text;
      final email = emailController.text;
      final phone = phoneController.text;
      final street = streetController.text;
      final city = cityController.text;
      final postal = postalController.text;
      final password = passwordController.text;
      try {
        final user = await AuthService.register(email, password);
        await _userController.addUser(user: user, phone: phone, name: name, userAddress: UserAddress(
            streetAddress: street, city: city, postalCode: postal));
        EasyLoading.dismiss();
        widget.onSuccess();
        textFieldClear();
      } on FirebaseException catch(error) {
        EasyLoading.dismiss();
        widget.onFailure(error.message!);
      }
    }
  }
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    phoneController.dispose();
    streetController.dispose();
    cityController.dispose();
    postalController.dispose();
    super.dispose();
  }

  void textFieldClear() {
    emailController.clear();
    passwordController.clear();
    nameController.clear();
    phoneController.clear();
    streetController.clear();
    cityController.clear();
    postalController.clear();
  }
}
