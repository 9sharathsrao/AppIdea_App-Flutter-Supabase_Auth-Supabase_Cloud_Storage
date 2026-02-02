import 'package:appidea/view/auth/auth_screen.dart';
import 'package:appidea/view/homeScreen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Splashscreen extends StatelessWidget {
  const Splashscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Supabase.instance.client.auth.currentUser == null ? AuthScreen() : Homescreen();
  }
}