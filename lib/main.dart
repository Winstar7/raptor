import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/providers/credit_provider.dart';
import 'core/screens/credit_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CreditProvider()),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: CreditScreen(),
      ),
    );
  }
}
