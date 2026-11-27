import 'package:flutter/material.dart';

import 'package:rollingsweets/animated_diamond.dart';
import 'package:rollingsweets/widgets/social_icons.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Stack(
        children: [
          const DiamondFadeInGrid(),
          Center(
            child: Image.asset(
              'assets/images/rs_logo_main.png',
              fit: BoxFit.cover,
              color: Colors.black,
            ),
          ),
          const SocialIconsRow(),
        ],
      ),
    );
  }
}
