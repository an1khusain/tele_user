import 'package:flutter/material.dart';

import '../utils/helper_functions.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 18.0),
            child:  UserAccountsDrawerHeader(
              accountName: Text('Anik Hossain', style: TextStyle(color: Theme.of(context).colorScheme.secondary)),
              accountEmail: Text('anik@email.com', style: TextStyle(color: Theme.of(context).colorScheme.secondary)),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text(
                  'A',
                  style: TextStyle(fontSize: 24),
                ),
              ),
            )
          ),
          ListTile(
            onTap: () {},
            leading: Icon(Icons.person),
            title: Text('Profile'),
          ),
          ListTile(
            onTap: () {},
            leading: Icon(Icons.shopping_cart),
            title: Text('Cart Items'),
          ),
          ListTile(
            onTap: () {},
            leading: Icon(Icons.settings),
            title: Text('Settings'),
          ),
          ListTile(
            onTap: () {
              showDia(context: context, title: 'Logout', body: 'Are you sure?', ac1: 'no', ac2: 'Yes');
            },
            leading: Icon(Icons.logout_outlined),
            title: Text('Log out'),
          ),
        ],
      ),
    );
  }
}
