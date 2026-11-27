import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:rollingsweets/contact_widget.dart';
import 'package:rollingsweets/launch_utils.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 700;
          return Container(
            color: Colors.white,
            padding: EdgeInsets.all(isMobile ? 10 : 24),
            child: SizedBox(
              width: isMobile ? double.infinity : 500,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 20),
                  Text(
                    'KONTAKT',
                    style: GoogleFonts.titilliumWeb(
                        fontSize: isMobile ? 24 : 30,
                        fontWeight: FontWeight.w300),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  const SizedBox(width: 50, child: Divider()),
                  const SizedBox(height: 30),
                  isMobile
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            _ContactInfo(isMobile: isMobile),
                            const SizedBox(height: 20),
                            const ContactForm(),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _ContactInfo(isMobile: isMobile),
                            const SizedBox(width: 20),
                            const ContactForm(),
                          ],
                        ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ContactInfo extends StatelessWidget {
  const _ContactInfo({required this.isMobile});

  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: isMobile ? 0 : 20),
        Text(
          'Rolling Sweets',
          style: GoogleFonts.titilliumWeb(
              fontSize: 18, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: isMobile ? 0 : 20),
        GestureDetector(
          onTap: launchEmail,
          child: Text(
            'emelie@rollingsweets.se',
            style: GoogleFonts.titilliumWeb(
                fontSize: 18, fontWeight: FontWeight.w300),
          ),
        ),
        Text(
          '076 - 227 09 73',
          style:
              GoogleFonts.titilliumWeb(fontSize: 18, fontWeight: FontWeight.w300),
        ),
        SizedBox(height: isMobile ? 0 : 20),
        Text(
          'Öland, Sweden',
          style:
              GoogleFonts.titilliumWeb(fontSize: 18, fontWeight: FontWeight.w300),
        ),
      ],
    );
  }
}
