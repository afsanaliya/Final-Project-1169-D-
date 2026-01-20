import 'package:flutter/material.dart';
import 'package:liya/AuthGate/auth_gate.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://mfhnipnabpxtakqbhkiq.supabase.co',
    anonKey: 'sb_publishable_oEGrj_XZ3V5M7bXXMKhh0A_KyaGaqfA',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      home: const AuthGate(),
    );
  }
}
