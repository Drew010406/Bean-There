import 'package:bean_there/core/theme/app_theme.dart';
import 'package:bean_there/features/favorites/top_spots.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import 'package:bean_there/features/map/map_screen.dart';
import 'package:bean_there/features/calendar/calendar.dart';

import 'package:bean_there/features/calendar/widgets/custom_icon_navbar.dart';

class HostScreen extends StatefulWidget {
  const HostScreen({super.key});

  @override
  State<HostScreen> createState() => _HostScreenState();
}


class _HostScreenState extends State<HostScreen> {

  int _currentIndex = 0;

  final List<Widget> _screens = [
    const MapScreen(),
    const CalendarScreen(),
    const TopSpotsScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: IndexedStack(

        index: _currentIndex,
        children: _screens,
      ),


      
      bottomNavigationBar: Container(

        decoration: BoxDecoration(

          border: Border(
            top: BorderSide(color: AppColors.primaryContainer, width: 4),

          ),

          borderRadius: BorderRadiusDirectional.circular(AppDimensions.radiusLg),

          color: AppColors.primaryContainer,

          boxShadow: [
            BoxShadow(color: AppColors.primaryOutline, offset: Offset(0, -4))
          ]
        ),

        child: NavigationBarTheme(

          data: NavigationBarThemeData(

            indicatorColor: Colors.transparent,
            overlayColor: WidgetStatePropertyAll(Colors.transparent),

            indicatorShape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(AppDimensions.radiusLg),
            ),

            labelPadding: EdgeInsets.all(AppDimensions.sm),
            height: 75,
            backgroundColor: Colors.transparent,

          ),

          child: NavigationBar(

            selectedIndex: _currentIndex,

            animationDuration: Duration(microseconds: 300),

            onDestinationSelected: (int index) {
              setState(() {
                _currentIndex = index;
              });
            },

            labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,

            destinations: [
              NavigationDestination(
                icon: buildIconWithLabel(Symbols.map, "Map", false),
                selectedIcon: buildIconWithLabel(Symbols.map, "Map", true),
                label: "Map"
              ),

              NavigationDestination(
                icon: buildIconWithLabel(Symbols.calendar_today, "Calendar", false),
                selectedIcon: buildIconWithLabel(Symbols.calendar_today, "Calendar", true),
                label: "Calendar"
              ),

              NavigationDestination(
                icon: buildIconWithLabel(Symbols.leaderboard, "Favorites", false),
                selectedIcon: buildIconWithLabel(Symbols.leaderboard, "Favorites", true),
                label: "Top Spots"
              )
            ]

          ) 
        )  
      )
    );
  }
}
