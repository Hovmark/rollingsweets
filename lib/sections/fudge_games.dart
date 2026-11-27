import 'package:flutter/material.dart';
import 'package:rollingsweets/main.dart';
import 'package:rollingsweets/launch_utils.dart';

class FudgeGamesSection extends StatelessWidget {
  const FudgeGamesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => launchInBrowser(spelUrl),
      child: Image.asset(
        'assets/images/fudgespelen_poster.png',
        width: double.infinity,
        fit: BoxFit.fitWidth,
      ),
    );
  }
}
