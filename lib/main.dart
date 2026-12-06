import 'package:bean_there/core/theme/app_theme.dart';
import 'package:bean_there/features/navigation/host_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {

  await dotenv.load(fileName: ".env");

  runApp(MaterialApp(
    
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    
    home: Scaffold(

      appBar: AppBar(

        centerTitle: true,
        toolbarHeight: 70,
        title: Text(
          "Bean There",
          style: AppTextStyles.appBarTitle,
        ),
        
        backgroundColor: AppColors.primaryContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          side: BorderSide(color: AppColors.primaryOutline, width: 3)
        ),

        surfaceTintColor: AppColors.primaryOutline,

      ),

      body: const HostScreen(),

    )

  ));
}

