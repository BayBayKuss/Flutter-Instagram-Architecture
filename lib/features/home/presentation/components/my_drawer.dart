import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:instagram_clone/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:instagram_clone/features/home/presentation/components/my_drawer_tile.dart';
import 'package:instagram_clone/features/profile/presentation/pages/profile_page.dart';
import 'package:instagram_clone/features/search/presentation/pages/search_page.dart';
import 'package:instagram_clone/features/settings/pages/settings_page.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            children: [
              // Logo
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 50.0),
                child: Icon(
                  Icons.person,
                  size: 80,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),

              // divider line
              Divider(color: Theme.of(context).colorScheme.secondary),

              // home tile
              MyDrawerTile(
                icon: Icons.home,
                onTap: () => Navigator.of(context).pop(),
                title: 'H O M E',
              ),

              // profile tile
              MyDrawerTile(
                icon: Icons.person,
                onTap: () {
                  // pop menu drawer
                  Navigator.of(context).pop();

                  // get current user id
                  final user = context.read<AuthCubit>().currentUser;
                  String? uid = user!.uid;

                  // navigate to profile page
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProfilePage(uid: uid),
                    ),
                  );
                },
                title: 'P R O F I L E',
              ),

              // search tile
              MyDrawerTile(
                icon: Icons.search,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SearchPage()),
                ),
                title: 'S E A R C H',
              ),

              // settings tile
              MyDrawerTile(
                icon: Icons.settings,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SettingsPage()),
                ),
                title: 'S E T T I N G S',
              ),

              const Spacer(),

              // log out tile
              MyDrawerTile(
                icon: Icons.logout,
                onTap: () => context.read<AuthCubit>().logout(),
                title: 'L O G O U T',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
