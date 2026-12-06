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

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.primaryContainer,
            border: Border(
              top: BorderSide.none,
              left: BorderSide(color: AppColors.primaryOutline, width: 3),
              right: BorderSide(color: AppColors.primaryOutline, width: 3),
              bottom: BorderSide(color: AppColors.primaryOutline, width: 3),
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(AppDimensions.radiusLg),
              bottomRight: Radius.circular(AppDimensions.radiusLg),
            ),
          ),
          child: AppBar(
            centerTitle: true,
            toolbarHeight: 70,
            backgroundColor: Colors.transparent,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            title: Text(
              "Bean There",
              style: AppTextStyles.appBarTitle,
            ),
          ),
        ),
      ),

      body: const HostScreen(),

    )

  ));
}

