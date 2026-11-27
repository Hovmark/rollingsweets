import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:rollingsweets/launch_utils.dart';
import 'package:rollingsweets/main.dart' show secondaryColor;

final newsCards = [
  const NewsCardWidget(
    title: 'Öländska företagare prisades på gala: "Betyder väldigt mycket"',
    description: 'Emelie korades till Årets unga företagare på Ölandsgalan.',
    imagePath: 'assets/images/news_award.jpg',
    sourceName: 'Ölandsbladet',
    url:
        'https://www.olandsbladet.se/oland/olandska-foretagare-prisades-pa-gala-betyder-valdigt-mycket/',
  ),
  const NewsCardWidget(
    title:
        'Småbarn och stora drömmar - Emelie, 31, kombinerar familjeliv och egna företag',
    description: '"Vissa är blygsamma, medan andra nästan glädjedansar."',
    imagePath: 'assets/images/news_smabarn.jpg',
    sourceName: 'Ölandsbladet',
    url:
        'https://www.olandsbladet.se/oland/smabarn-och-stora-drommar-emelie-31-kombinerar-familjeliv-och-egna-foretag/',
  ),
  const NewsCardWidget(
    title: 'När barnen lagt sig börjar Emelie, 31, göra cookies',
    description: 'Har två företag, en anställning, hus och tre småbarn.',
    imagePath: 'assets/images/news_cookies.jpg',
    sourceName: 'Barometern',
    url:
        'https://www.barometern.se/oland/nar-barnen-lagt-sig-borjar-emelie-gora-cookies/',
  ),
];

class MediaSection extends StatelessWidget {
  const MediaSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 700;
          return Column(
            children: [
              const SizedBox(height: 50),
              Text(
                'I MEDIA',
                style: GoogleFonts.titilliumWeb(
                  fontSize: 30,
                  fontWeight: FontWeight.w300,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              const SizedBox(
                width: 50,
                child: Divider(),
              ),
              const SizedBox(height: 30),
              if (!isMobile)
                Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  alignment: WrapAlignment.center,
                  children: newsCards,
                )
              else
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: newsCards
                        .map((c) => Padding(
                              padding: const EdgeInsets.only(right: 16),
                              child: c,
                            ))
                        .toList(),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class NewsCardWidget extends StatelessWidget {
  const NewsCardWidget({
    super.key,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.sourceName,
    required this.url,
  });

  final String title;
  final String description;
  final String imagePath;
  final String sourceName;
  final String url;

  Future<void> _open() => launchInBrowser(Uri.parse(url));

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _open,
      child: Container(
        width: 280,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: secondaryColor,
                  child: const Center(
                    child: Icon(Icons.newspaper, color: Colors.white, size: 40),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    sourceName.toUpperCase(),
                    style: GoogleFonts.titilliumWeb(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: secondaryColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    title,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.titilliumWeb(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.titilliumWeb(
                      fontSize: 13,
                      fontWeight: FontWeight.w300,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Läs mer',
                        style: GoogleFonts.titilliumWeb(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.arrow_forward, size: 14),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
