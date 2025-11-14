import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabasetest/provider/authProvider.dart';
import 'package:supabasetest/screens/loginScreen.dart';
import 'package:supabasetest/subabaseHelper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Subabasehelper.init();

  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => AuthProvider())],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Supabase Auth Demo', home: LoginPage());
  }
}
