import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_web_sample/config/app_route_path.dart';
import 'package:flutter_web_sample/features/responsive_home/view/responsive_home_view.dart';
import 'package:flutter_web_sample/util/util.dart';
import 'package:go_router/go_router.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          // DrawerHeader(
          //   decoration: BoxDecoration(
          //     color: Theme.of(context).colorScheme.inversePrimary,
          //   ),
          //   child: Text("My App", style: TextStyle(color: Colors.white)),
          // ),
          ListTile(
            title: const Text('Home'),
            onTap: () {
              context.pop();
              AppUtils.scrollTo(homeKey);
            },
          ),
          ListTile(
            title: const Text('Organization'),
            onTap: () {
              AppUtils.scrollTo(organizationKey);
              context.pop();
            },
          ),
          ListTile(
            title: const Text('Integrations'),
            onTap: () {
              AppUtils.scrollTo(integrationKey);
              context.pop();
            },
          ),
          ListTile(
            title: const Text('Prices'),
            onTap: () {
              context.pop();
            },
          ),
        ],
      ),
    );
  }
}
