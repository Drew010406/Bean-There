import 'package:bean_there/core/theme/app_theme.dart';
import 'package:bean_there/core/utils/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class MapScreen extends StatefulWidget {

  const MapScreen({super.key});
  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {

  late MapLibreMapController mapController;
  final LatLng _center = const LatLng(13.144167, 123.725763);

  final mapLibreKey = dotenv.env["MAP_LIBRE_API_KEY"] ?? "";

  @override
  Widget build(BuildContext context) {
    if (mapLibreKey.isEmpty) {
      return const Scaffold(
        body: Center(
          child: Text("Map configuration missing"),
        ),
      );
    }

    return Scaffold(
      body: Stack(
        children: [

          MapLibreMap(
            compassEnabled: false,
            initialCameraPosition: CameraPosition(target: _center, zoom: 15.0),

            styleString: mapLibreKey,
            onMapCreated: (controller) => mapController = controller,
            myLocationEnabled: true,
          ),

          Positioned(
            top: AppDimensions.lg,
            left: AppDimensions.lg,
            right: AppDimensions.lg,


            child: Container(

              padding: EdgeInsets.all(AppDimensions.sm),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppDimensions.radiusFull),

              ),

              child: TextField(
                
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hint: Text(
                    "Search for a place...",
                    style: GoogleFonts.dmSans(
                      fontSize: context.responsiveFontSize(20),
                      color: AppColors.hint,
                      ),
                  ),
                  icon: Padding(
                    padding: EdgeInsets.only(left: AppDimensions.sm),
                    child: Icon(Icons.search, color: AppColors.primary, size: AppDimensions.iconMd,),
                  ) 
                ),
              )
              
            ) 
            
            )


        ],
      )
    ); 
      
      
      
  }
}