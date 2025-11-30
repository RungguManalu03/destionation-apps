import 'package:flutter/material.dart';

class LogoSection extends StatelessWidget {
  final double width;
  final double height;
  final String? logoPath;
  final EdgeInsets padding;

  const LogoSection({
    Key? key,
    this.width = 200,
    this.height = 120,
    this.logoPath = 'lib/assets/icons/erlangga.png',
    this.padding = const EdgeInsets.all(0),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: SizedBox(
        width: width,
        height: height,
        child: logoPath != null && logoPath!.isNotEmpty
            ? Image.asset(
                logoPath!,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: const Color(0xFF5C40CC).withOpacity(0.1),
                    child: Center(
                      child: Icon(
                        Icons.image_not_supported,
                        size: width * 0.4,
                        color: const Color(0xFF5C40CC),
                      ),
                    ),
                  );
                },
              )
            : Container(
                color: const Color(0xFF5C40CC).withOpacity(0.1),
                child: Center(
                  child: Icon(
                    Icons.business,
                    size: width * 0.4,
                    color: const Color(0xFF5C40CC),
                  ),
                ),
              ),
      ),
    );
  }
}
