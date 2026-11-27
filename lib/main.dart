import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rollingsweets/launch_utils.dart';
import 'package:rollingsweets/sections/contact.dart';
import 'package:rollingsweets/sections/fudge_games.dart';
import 'package:rollingsweets/sections/header.dart';
import 'package:rollingsweets/sections/media.dart';
import 'package:rollingsweets/sections/products.dart';
import 'package:rollingsweets/sections/wagon.dart';
import 'package:rollingsweets/widgets/social_icons.dart';

const Color maincolor = Color.fromRGBO(204, 182, 163, 1);
const Color secondaryColor = Color.fromARGB(255, 173, 143, 116);
final Uri spelUrl = Uri.parse('https://spela.rollingsweets.se');
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rolling Sweets',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: maincolor,
        textTheme: GoogleFonts.titilliumWebTextTheme(
          Theme.of(context).textTheme.apply(bodyColor: Colors.black),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController scrollController = ScrollController();

  static const double sectionHeight = 600;
  int currentSectionIndex = 0;

  // Keyed by menu index (0: Hem, 1: Produkter, 2: Vagnen, 3: I Media,
  // 4: Kontakt). Using keys instead of hardcoded pixel offsets keeps this
  // correct regardless of content above a section changing height (e.g. the
  // poster banner).
  final Map<int, GlobalKey> _sectionKeys = {
    0: GlobalKey(),
    1: GlobalKey(),
    2: GlobalKey(),
    3: GlobalKey(),
    4: GlobalKey(),
  };
  final List<Widget> _sections = [
    const HeaderSection(),
    const ProductsSection(),
    const WagonSection(),
    const MediaSection(),
    const ContactSection(),
  ];

  void _scrollToSection(int index) {
    setState(() => currentSectionIndex = index);
    final context = _sectionKeys[index]?.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: LayoutBuilder(
          builder: (context, constraints) {
            bool isMobile = constraints.maxWidth < 600;
            return Container(
              color: maincolor,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'assets/images/rs_logo_main.png',
                    color: Colors.black,
                  ),
                  if (!isMobile)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _menuButton('Hem', 0),
                        _menuButton('Produkter', 1),
                        _menuButton('Vagnen', 2),
                        _externalMenuButton('Spel', spelUrl),
                        _menuButton('I Media', 3),
                        _menuButton('Kontakt', 4),
                      ],
                    )
                  else
                    Builder(
                      builder: (context) => IconButton(
                        icon: const Icon(Icons.menu, color: Colors.black),
                        onPressed: () => Scaffold.of(context).openEndDrawer(),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
      endDrawer: Drawer(
        backgroundColor: maincolor,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: maincolor),
              child: Image.asset('assets/images/rs_logo_main.png',
                  color: Colors.black),
            ),
            ListTile(
              title: const Text('Hem'),
              onTap: () {
                Navigator.of(context).pop();
                _scrollToSection(0);
              },
            ),
            ListTile(
              title: const Text('Produkter'),
              onTap: () {
                Navigator.of(context).pop();
                _scrollToSection(1);
              },
            ),
            ListTile(
              title: const Text('Vagnen'),
              onTap: () {
                Navigator.of(context).pop();
                _scrollToSection(2);
              },
            ),
            ListTile(
              title: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Spel'),
                  SizedBox(width: 6),
                  Icon(Icons.open_in_new, size: 14),
                ],
              ),
              onTap: () {
                Navigator.of(context).pop();
                launchInBrowser(spelUrl);
              },
            ),
            ListTile(
              title: const Text('I Media'),
              onTap: () {
                Navigator.of(context).pop();
                _scrollToSection(3);
              },
            ),
            ListTile(
              title: const Text('Kontakt'),
              onTap: () {
                Navigator.of(context).pop();
                _scrollToSection(4);
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                SizedBox.expand(
                  child: Image.asset(
                    'assets/images/cookies.png',
                    fit: BoxFit.cover,
                  ),
                ),
                SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ..._sections.map(
                        (section) => _section(
                          key: _sectionKeys[_sections.indexOf(section)],
                          color: maincolor,
                          child: section,
                        ),
                      ),
                      Container(
                        color: maincolor,
                        padding: const EdgeInsets.all(16),
                        width: double.infinity,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SocialIconsRow(spacing: 10),
                            Text(
                              '© 2025 Hovmark',
                              style: GoogleFonts.titilliumWeb(
                                fontSize: 14,
                                fontWeight: FontWeight.w300,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuButton(String title, int index) {
    return TextButton(
      onPressed: () => _scrollToSection(index),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Text(
          title.toUpperCase(),
          style: GoogleFonts.titilliumWeb(
            fontWeight: currentSectionIndex == index
                ? FontWeight.w500
                : FontWeight.w300,
            color: currentSectionIndex == index ? Colors.white : Colors.white60,
          ),
        ),
      ),
    );
  }

  Widget _externalMenuButton(String title, Uri url) {
    return TextButton(
      onPressed: () => launchInBrowser(url),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title.toUpperCase(),
              style: GoogleFonts.titilliumWeb(
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.open_in_new, size: 14, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget _section(
      {Key? key,
      required Color? color,
      required Widget child,
      double height = sectionHeight}) {
    return Column(
      children: [
        Container(
          key: key,
          height: height,
          width: double.infinity,
          color: color,
          child: child,
        ),
        const SizedBox(height: 200),
      ],
    );
  }
}
