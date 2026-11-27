import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const String _wagonDescription =
    'Det här är mitt omgjorda släp som jag står i när jag är ute på marknader – ett litet rullande popup-café och glassbar där all försäljning sker direkt över disk. Släpet har blivit en del av helhetsupplevelsen: personligt, hemtrevligt och fullt av doften från nybakade kakor och färsk glass. \n\nVid förfrågan går det även att hyra vagnen till event, kunddagar eller andra tillfällen där du vill bjuda på något gott med lite extra charm.';

class WagonSection extends StatelessWidget {
  const WagonSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 700;
          return Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.all(isMobile ? 10 : 40),
            padding: EdgeInsets.all(isMobile ? 8 : 20),
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/truck.jpg',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 180,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'VAGNEN',
                        style: GoogleFonts.titilliumWeb(
                            fontSize: 26, fontWeight: FontWeight.w300),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      const SizedBox(width: 50, child: Divider()),
                      const SizedBox(height: 10),
                      Text(
                        _wagonDescription,
                        style: GoogleFonts.titilliumWeb(
                          fontSize: 15,
                          fontWeight: FontWeight.w300,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        width: 400,
                        child: Column(
                          children: [
                            const SizedBox(height: 20),
                            Text(
                              'VAGNEN',
                              style: GoogleFonts.titilliumWeb(
                                  fontSize: 30, fontWeight: FontWeight.w300),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 20),
                            const SizedBox(width: 50, child: Divider()),
                            const SizedBox(height: 30),
                            Text(
                              _wagonDescription,
                              style: GoogleFonts.titilliumWeb(
                                fontSize: 16,
                                fontWeight: FontWeight.w300,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: SizedBox(
                          height: 450,
                          child: Image.asset(
                            'assets/images/truck.jpg',
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ),
                    ],
                  ),
          );
        },
      ),
    );
  }
}
