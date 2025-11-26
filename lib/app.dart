import 'package:firebase_first_flutter/ui/screen/match_list_screen.dart';
import 'package:flutter/material.dart';

class FootBallApp extends StatefulWidget {
  const FootBallApp({super.key});

  @override
  State<FootBallApp> createState() => _FootBallAppState();
}

class _FootBallAppState extends State<FootBallApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MatchListScreen(),
    );
  }
}
