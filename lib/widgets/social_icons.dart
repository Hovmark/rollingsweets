import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:rollingsweets/launch_utils.dart';

class SocialIconsRow extends StatelessWidget {
  const SocialIconsRow({super.key, this.spacing = 20});

  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _InstagramButton(),
        SizedBox(width: spacing),
        _FacebookButton(),
      ],
    );
  }
}

class _FacebookButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => launchInBrowser(Uri.parse(
          'https://www.facebook.com/people/Rolling-Sweets/61571098946086/#')),
      child: const Align(
        alignment: AlignmentDirectional.bottomCenter,
        child: Padding(
          padding: EdgeInsets.only(bottom: 20.0),
          child: Icon(
            Icons.facebook,
            color: Colors.white,
            size: 50,
          ),
        ),
      ),
    );
  }
}

class _InstagramButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => launchInBrowser(
          Uri.parse('https://www.instagram.com/rollingsweetsoland/')),
      child: const Align(
        alignment: AlignmentDirectional.bottomCenter,
        child: Padding(
          padding: EdgeInsets.only(bottom: 20.0),
          child: FaIcon(
            FontAwesomeIcons.instagram,
            color: Colors.white,
            size: 50,
          ),
        ),
      ),
    );
  }
}
