import 'package:flutter/material.dart';
import 'package:gstore_esprit/pages/auth/reset_password.dart';
import 'package:gstore_esprit/pages/auth/update_user.dart';
import 'package:gstore_esprit/pages/navigations/nav_bottom.dart';
import 'package:gstore_esprit/pages/navigations/nav_tab.dart';

import 'pages/library/my_games.dart';
import 'pages/product_details.dart';
import 'pages/auth/signup.dart';
import 'pages/auth/signin.dart';
import 'pages/home/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Workshops 5GamiX",
      routes: {
        "/": (context) => const Signin(),
        "/signup": (context) => const Signup(),
        "/restPwd": (context) => const ResetPassword(),
        "/home/editProfile": (context) => const UpdateUser(),
        "/navTab": (context) => const NavTab(),
        "/navBottom": (context) => const NavBottom(),
      },
    );
  }
}
