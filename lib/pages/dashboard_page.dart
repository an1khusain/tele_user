import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tele_user/controllers/telescope_controller.dart';
import 'package:tele_user/custom_widgets/main_drawer.dart';

import '../controllers/user_controller.dart';
import '../custom_widgets/telescope_grid_item_view.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final TeleController _teleController = Get.put(TeleController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MainDrawer(),
      appBar: AppBar(
        title: Text('DashBoard'),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.notifications)),
        ],
      ),
      body: GetBuilder<TeleController>(
        builder: (_) => GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
          ),
          itemCount: _teleController.telescopeList.length,
          itemBuilder: (context, index) {
            final telescope = _teleController.telescopeList[index];
            return TelescopeGridItemView(telescope: telescope);
          },
        ),
      ),
    );
  }
}
