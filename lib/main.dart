import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:planti_app/firebase_options.dart';
import 'package:planti_app/provider/auth_provider.dart';
import 'package:planti_app/provider/bottom_nav_provider.dart';
import 'package:planti_app/screen/home_screen.dart';
import 'package:planti_app/auth/login_screen.dart';
import 'package:planti_app/screen/main_screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (context)=>AuthProvider()),
      ChangeNotifierProvider(create: (context)=>BottomNavProvider()),

    ],
    child: MainApp(),)
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Consumer<AuthProvider>(
        builder: (context, auth, _) {
          return auth.user != null ? MainScreen() : LoginScreen();
        },
      ),
    );
  }
}
