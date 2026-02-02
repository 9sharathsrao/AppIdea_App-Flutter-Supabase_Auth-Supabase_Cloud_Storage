import 'package:appidea/NetworkAwareWidget.dart';
import 'package:appidea/splashScreen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{

  //Configuring Supabase
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(url: 'https://nasbhgzuipfxogkbfstx.supabase.co',anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5hc2JoZ3p1aXBmeG9na2Jmc3R4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjgyMTEwNjUsImV4cCI6MjA4Mzc4NzA2NX0.qQ6UydYQfwrm1khg5PIbSLMGdKqSh3p01L37PTHhphE');

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    home: NetworkAwareWidget(child: Splashscreen())
      );
  }
}
