import 'package:flutter/material.dart';
import 'package:songapp_easysong/core/di/dependency_injection.dart';
import 'package:songapp_easysong/core/theme.dart';
import 'package:songapp_easysong/features/onboarding/presentation/onboarding_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  // Espera a que la base de datos (registerSingletonAsync) este lista.
  await getIt.allReady();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    const MaterialTheme materialTheme = MaterialTheme();
    return MaterialApp(
      title: 'SongApp',
      theme: materialTheme.light(),
      darkTheme: materialTheme.dark(),
      debugShowCheckedModeBanner: false,
      home: const OnboardingPage(),
    );
  }
}
