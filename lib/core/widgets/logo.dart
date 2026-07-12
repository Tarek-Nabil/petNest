import 'package:flutter/material.dart';
import 'package:pet_nest/core/theme/app_color.dart';
import 'package:google_fonts/google_fonts.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 55,
          height: 55,
          decoration: BoxDecoration(
            color: AppColors.appprimary,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.pets, color: Colors.white, size: 30),
        ),

        const SizedBox(width: 12),

        RichText(
          text: TextSpan(
            style: GoogleFonts.dmSans(
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
            children: [
              const TextSpan(
                text: "Pet",
                style: TextStyle(color: Colors.black87),
              ),
              TextSpan(
                text: "Nest",
                style: GoogleFonts.dmSans(
                  color: AppColors.appprimary,
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
