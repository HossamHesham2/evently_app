import 'package:evently_v2/core/assets/assets_manager.dart';
import 'package:evently_v2/core/providers/user_provider.dart';
import 'package:evently_v2/core/routes/routes_manager.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {


  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      // ignore: use_build_context_synchronously
      Navigator.pushReplacementNamed(
        context,
        UserProvider().firebaseUser != null
            ? RoutesManager.homeLayout
            : RoutesManager.introScreen,
      );
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(child: Image.asset(PngAssets.logo)),
            Image.asset(PngAssets.logoBrand),
          ],
        ),
      ),
    );
  }
}
