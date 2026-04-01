import 'package:british_transport_app/screens/dashboard.dart';
import 'package:british_transport_app/screens/home_page.dart';
import 'package:british_transport_app/widget_tree.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  Widget firstScreen = const WidgetTree();
  // Initialize Firebase
  runApp(BritishTransportApp(firstScreen: firstScreen));
}

class BritishTransportApp extends StatelessWidget {
  final Widget firstScreen;
  const BritishTransportApp({super.key, required this.firstScreen});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: firstScreen,
      routes: {
        '/dashboard': (context) => const Dashboard(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}
