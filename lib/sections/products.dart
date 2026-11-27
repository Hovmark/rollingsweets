import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final products = [
  ProductWidget(
      header: 'Cookie-Glass',
      description:
          'Två kakor med en kula glass emellan. Finns i glasssmakerna smakerna vanilj, pistage och rabarber',
      customIcon: Image.asset(
        'assets/icons/cookieglass.png',
        color: Colors.white,
        height: 80,
      ),
      icon: Icons.icecream_outlined),
  const ProductWidget(
      header: 'Cookies',
      description:
          'Härliga, hemmabakade kakor. Krispiga på ytan med en mjuk mitten, finns i  smakerna Chocolate chip, White Chocolate chip, Farmors kola.',
      icon: Icons.cookie_outlined),
  ProductWidget(
      header: 'Fudge',
      description:
          'Mjuk fudge med en krämig konsistens. Bakas i smakerna choklad, vit choklad, salt kola och lakrits.',
      customIcon: Image.asset(
        'assets/icons/fudge.png',
        color: Colors.white,
        height: 80,
      ),
      icon: Icons.crop_square),
  ProductWidget(
      header: 'Brända Mandlar',
      description:
          'Klassiska brända mandlar med en söt och krispig yta. Perfekta som snacks eller som present.',
      customIcon: Image.asset(
        'assets/icons/almonds.png',
        color: Colors.white,
        height: 80,
      ),
      icon: Icons.gesture_outlined),
];

class ProductsSection extends StatelessWidget {
  const ProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 700;
          return Column(
            children: [
              const SizedBox(height: 70),
              Text(
                'PRODUKTER',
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
              const SizedBox(height: 20),
              if (!isMobile)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: products,
                )
              else
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: products,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class ProductWidget extends StatelessWidget {
  const ProductWidget({
    super.key,
    required this.header,
    required this.description,
    this.icon,
    this.customIcon,
  });
  final String header;
  final String description;
  final IconData? icon;
  final Widget? customIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 2),
            borderRadius: BorderRadius.circular(100),
          ),
          child: Padding(
            padding: EdgeInsets.all(customIcon != null ? 16.0 : 27.0),
            child: customIcon ??
                Icon(
                  icon,
                  size: 60,
                  color: Colors.white,
                ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          header,
          style: GoogleFonts.titilliumWeb(
            fontSize: 20,
            fontWeight: FontWeight.w300,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: 200,
          child: Text(
            description,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
