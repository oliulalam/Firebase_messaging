import 'package:firebase_first_flutter/entities/football.dart';
import 'package:flutter/material.dart';

class FootBallScoreCard extends StatefulWidget {
  const FootBallScoreCard({
    super.key, required this.football,
  });

  final Football football;

  @override
  State<FootBallScoreCard> createState() => _FootBallScoreCardState();
}

class _FootBallScoreCardState extends State<FootBallScoreCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),

      child: Padding(
        padding:  EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            buildTeam(widget.football.team1Name, widget.football.team1),

            Text("vs"),

            buildTeam(widget.football.team2Name, widget.football.team2)
          ],
        ),
      ),
    );
  }

  Widget buildTeam(String teamName, int score) {
    return Column(
            children: [
              Text(score.toString(), style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),),
              Text(teamName, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),)
            ],
          );
  }
}