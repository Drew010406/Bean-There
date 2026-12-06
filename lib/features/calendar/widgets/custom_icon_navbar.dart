import 'package:bean_there/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget buildIconWithLabel(IconData icon, String label, bool selected) {

  if (selected) {
    return Container(
    
      padding: EdgeInsets.fromLTRB(AppDimensions.lg, AppDimensions.sm, AppDimensions.lg, AppDimensions.sm),
      decoration: BoxDecoration(

        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        color: AppColors.primary,
        boxShadow: [
          BoxShadow(color: const Color.fromARGB(255, 141, 112, 124), offset: Offset(0, 3))
        ]
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        
        children: [

          Icon(icon, size: AppDimensions.iconMd, weight: 1000, color: Colors.white,),

          Padding(
            padding: EdgeInsets.only(bottom: AppDimensions.xs)
          ),

          Text(
            label,
            style: GoogleFonts.dmSans(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  else {
    return Container(
      padding: EdgeInsets.fromLTRB(AppDimensions.lg, AppDimensions.sm, AppDimensions.lg, AppDimensions.sm),

      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [

          Icon(icon, size: AppDimensions.iconMd, weight: 1000,),

          Padding(
            padding: EdgeInsets.only(bottom: AppDimensions.xs)
          ),

          Text(
            label,
            style: GoogleFonts.dmSans(
              fontSize: 12,
              fontWeight: FontWeight.bold
            ),
          ),
        ],
      ),
    );
    
  }
  
}
