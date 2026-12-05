import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_companion/ui/screens/auth_gate.dart';
import 'package:school_companion/ui/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');

  runApp(const ProviderScope(child: SchoolCompanionApp()));
}

class SchoolCompanionApp extends StatelessWidget {
  const SchoolCompanionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'School Companion',
      theme: AppTheme.light,
      home: const AuthGate(),
    );
  }
}