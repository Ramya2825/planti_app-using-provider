import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:planti_app/provider/auth_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('Home'),
        actions: [
          IconButton(
            onPressed: () => context.read<AuthProvider>().logout(),
            icon:  Icon(Icons.logout),
          ),
        ],
      ),
    );
  }
}
