import 'package:flutter/material.dart';
import 'package:study_club_1/home.dart';
import 'edit_profile.dart';
import 'global_var.dart';
import 'profile.dart';
import 'history.dart';

void
main() async {
  runApp(
    const MyApp(),
  );
}

class MyApp
    extends
        StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return MaterialApp(
      initialRoute: "/",
      routes: {
        '/':
            (
              context,
            ) => const Home(),
        '/profile':
            (
              context,
            ) => ProfilePage(),

        '/profile/edit':
            (
              context,
            ) => Profileedit(
              title: 'Edit Profile',
            ),

        '/history':
            (
              context,
            ) => History(),
      },
    );
  }
}
