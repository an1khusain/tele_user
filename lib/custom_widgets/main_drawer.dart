import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tele_user/controllers/user_controller.dart';

import '../models/app_user.dart';
import '../utils/helper_functions.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final UserController userController = Get.put(UserController());
    return Drawer(
          child: Obx(() {

            final user = userController.appUser.value;

            // Loading state
            if (user == null) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            return  ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 18.0),
                    child: UserAccountsDrawerHeader(
                      accountName: Text(
                        user.userName!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                      accountEmail: Text(
                        user.emailAddress,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                      currentAccountPicture: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Text('A', style: TextStyle(fontSize: 24)),
                      ),
                    ),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Icon(Icons.person),
                    title: Text('Profile'),
                  ),
                  ListTile(
                    onTap: () {
                      Navigator.pop(context);
                      Get.toNamed('/cart-view');
                    },
                    leading: Icon(Icons.shopping_cart),
                    title: Text('My Cart'),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Icon(Icons.settings),
                    title: Text('Settings'),
                  ),
                  ListTile(
                    onTap: () {
                      showDia(
                        context: context,
                        title: 'Logout',
                        body: 'Are you sure?',
                        ac1: 'no',
                        ac2: 'Yes',
                      );
                    },
                    leading: Icon(Icons.logout_outlined),
                    title: Text('Log out'),
                  ),
                ],
              );
            }
          ),
        );
  }
}
