import 'package:bean_there/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart' hide TextDirection;

import 'package:bean_there/core/utils/context_extension.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {

  final DateTime _focusedDay = DateTime.now();
  final DateTime _firstDay = DateTime(2026, 1, 6);
  final DateTime _lastDay = DateTime(2040,12,31);

  bool clicked = false;
  DateTime ? _selectedDay;

  final Map<String, (String label,DateTime date, String url)> dateRecord = {

    "Happy Petals" : ("Monthsarry Date", DateTime(2026, 9, 19, 19, 30), "assets/images/happy_petals.jpg"),
    "Kape sa Harong": ("BUKAS Date", DateTime(2026, 9, 18, 19, 30), "assets/images/kape_sa_harong.jpg"),
    "Kape Aldaw": ("Monthsarry Date", DateTime(2026, 10, 19, 19, 30), "assets/images/kafe_aldaw.jpg"),
    "Kin Coffee": ("Monthsarry Date", DateTime(2026, 10, 19, 19, 30), "assets/images/kafe_aldaw.jpg"),
    "528 Ilawod": ("Monthsarry Date", DateTime(2026, 10, 19, 19, 30), "assets/images/kafe_aldaw.jpg"),
    "Random ass cafe": ("Monthsarry Date", DateTime(2026, 10, 19, 19, 30), "assets/images/kafe_aldaw.jpg")
  };

  void _onDateTapped(MapEntry<String, (String, DateTime, String)> entry) {
    debugPrint("Tapped: ${entry.key}");
  }

  @override
  Widget build(BuildContext context) {

    final screenWidth = context.screenWidth;
    final screenHeight = context.screenHeight;

    var upcomingDates = dateRecord.entries.toList();
    var overlayPortalController = OverlayPortalController();

    return Scaffold(
      backgroundColor: AppColors.background,

      body: Stack(

        children: [

         //BACKGROUND FILLER FOR THE WHITE BACKGROUND IN THE CALENDAR
          Container(
            margin: EdgeInsets.fromLTRB(AppDimensions.lg, AppDimensions.calendarBackgroundTop, AppDimensions.lg, 0),
            height: AppDimensions.calendarBackgroundHeight,
            decoration: BoxDecoration(
              color: AppColors.surface,
              border: Border.all(color: AppColors.shadow, width: 3.0),
              borderRadius:  BorderRadius.circular(AppDimensions.radiusLg),
              boxShadow: [BoxShadow(color: AppColors.shadow, offset: Offset(0,3))]    
            ),

          ),

          //CALENDAR LAYOUT
          Container(
            margin: EdgeInsets.fromLTRB(AppDimensions.lg, 0.0, AppDimensions.lg, 0),
            padding: EdgeInsets.only(left: AppDimensions.lg, right: AppDimensions.lg),
            child: TableCalendar(

              rowHeight: 45.0,
              sixWeekMonthsEnforced: true,

              focusedDay: _focusedDay, 
              firstDay: _firstDay, 
              lastDay: _lastDay,

              selectedDayPredicate: (day) {
                return isSameDay(_selectedDay, day);
              },

              onDaySelected: (selectedDay, focusedDay ) {
                setState(() {
                  _selectedDay = selectedDay;
                  focusedDay = _focusedDay;  
                });
              },


              headerStyle: HeaderStyle(

                headerPadding: EdgeInsets.only(top: AppDimensions.xs),

                titleCentered: true,
                formatButtonVisible: false,
                titleTextStyle: GoogleFonts.dmSans(
                  color: const Color.fromARGB(255, 220, 74, 123),
                  fontSize: context.responsiveFontSize(18),
                  fontWeight: FontWeight.bold
                ),

                leftChevronMargin: EdgeInsets.only(left: AppDimensions.md),
                rightChevronMargin: EdgeInsets.only(right: AppDimensions.md),

                leftChevronIcon: Icon(Icons.arrow_back_ios, color: const Color.fromARGB(255, 220, 74, 123),),
                rightChevronIcon: Icon(Icons.arrow_forward_ios, color: const Color.fromARGB(255, 220, 74, 123),)

              ),

              calendarStyle: CalendarStyle(
                markersAlignment: Alignment.center,
                

                cellMargin: EdgeInsets.all(AppDimensions.xs),
                todayDecoration: ShapeDecoration(

                  color: AppColors.heartPink,
                  shape: HeartBorder(),
                  ),

                selectedDecoration: ShapeDecoration(

                  color: AppColors.primary,
                  shape: HeartBorder(),
                  ),

                defaultTextStyle: GoogleFonts.dmSans(
                  fontSize: context.responsiveFontSize(15),
                  ),

                rowDecoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(AppDimensions.radiusXl), bottomRight: Radius.circular(AppDimensions.radiusXl)),

                  ),

                tableBorder: TableBorder(
                  top: BorderSide(color: Colors.white),
                  left: BorderSide(color: Colors.white),
                  bottom: BorderSide(color: Colors.white),
                  right: BorderSide(color: Colors.white),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
                  
                  
                ),
              ),

              daysOfWeekHeight: AppDimensions.daysOfWeekHeight,
              daysOfWeekStyle: DaysOfWeekStyle(

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(40.0), topRight: Radius.circular(40.0))
                ),

                weekdayStyle: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),

                weekendStyle: const TextStyle(
                  color: Color.fromARGB(255, 242, 105, 205),
                  fontWeight: FontWeight.bold,

                ),


                dowTextFormatter: (date,locale) {
                  return DateFormat.E(locale).format(date)[0];
                }

              ),

            ),
            

          ),

          //UPCOMING DATES LAYOUT
          Container(
          
            margin: EdgeInsets.only(top: AppDimensions.upcomingDatesTop, left: 23, right: 19),


            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                //Header
                  Text(
                    "Upcoming Dates",
                    style: GoogleFonts.dmSans(
                      color: Colors.black,
                      fontSize: 30.0,
                      fontWeight: FontWeight.bold,
                    )
                  ),

                Expanded(

                  child: ListView.builder(
                    itemCount: upcomingDates.length,
                    itemBuilder: (context, index) {
                      
                      final scheduledDate = upcomingDates[index];
                      final place = scheduledDate.key;
                      final description = scheduledDate.value.$1;
                      final time = DateFormat('hh:mm a').format(scheduledDate.value.$2);
                      final date = scheduledDate.value.$2;
                      final logo = scheduledDate.value.$3;

                      String day;
                      DateTime now = DateTime.now();
                      DateTime tomorrow = now.add(Duration(days: 1));

                      if (date.year == now.year && date.month == now.month && date.day == now.day) {
                        day = "Today";
                      } 
                      else if (date.year == tomorrow.year && date.month == tomorrow.month && date.day == tomorrow.day) {
                        day = "Tom.";
                      } 
                      else {
                        day = DateFormat('MMM dd').format(date);
                      }

                      //ITEMS
                      return InkWell(
                        onTap: () => _onDateTapped(scheduledDate),
                        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
                        child: Container(

                          margin: EdgeInsets.only(top: AppDimensions.xs, bottom: AppDimensions.sm),
                          padding: EdgeInsets.fromLTRB(AppDimensions.sm, AppDimensions.xs, AppDimensions.sm, AppDimensions.xs),
                          alignment: Alignment.center,

                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: AppColors.shadow, width: 2.0),
                            borderRadius:  BorderRadius.circular(AppDimensions.radiusXl),
                            boxShadow: [BoxShadow(color: AppColors.shadow, offset: Offset(0,2),)]
                          ),

                          child: ListTile(

                            leading: CircleAvatar(
                              radius: 24.0,
                              backgroundImage: AssetImage(logo),
                              
                            ), 

                            title: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Text(
                                    place, 
                                    style: GoogleFonts.dmSans(color: Colors.black, fontSize: context.responsiveFontSize(18), fontWeight: FontWeight.bold),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),

                                const SizedBox(width: 8.0,),

                                Container(

                                  padding: EdgeInsets.only(top: 2, bottom: 2, left:3, right:3),
                                  height: AppDimensions.dayTagHeight,
                                  width: AppDimensions.dayTagWidth,

                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.black),

                                    color: AppColors.tagBackground,
                                    borderRadius: BorderRadiusGeometry.circular(AppDimensions.radiusFull)                                  
                                  ),

                                  child: Text(
                                    day,
                                    maxLines: 2,
                                    style: GoogleFonts.dmSans(
                                      color: Colors.black,
                                      fontSize: context.responsiveFontSize(15),
                                      fontWeight: FontWeight.bold
                                    ),
                                    textAlign: TextAlign.center,

                                  )
                                )

                              ],
                            ),
                             
                            subtitle: Row(

                              children: [
                                Icon(Icons.schedule, color: Colors.grey),
                                SizedBox(width: 10,),
                                Expanded(
                                  child: Text(
                                    "$description - $time", 
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.dmSans(color: const Color.fromARGB(255, 17, 16, 16), fontSize: context.responsiveFontSize(14)),
                                    
                                  ),
                                ),
                              ]
                              ),
                            isThreeLine: true,
                        )
                      )
                      );
                      
                    }
                  ),
                ) 
              ]  
            )
          ),

          //ADD DATE BUTTON
          Container(

            margin: EdgeInsets.fromLTRB(context.percentWidth(78), context.percentHeight(72), 10, 10),

            child: Theme(
              data: Theme.of(context).copyWith(
                shadowColor: Color.fromARGB(113, 248, 3, 85),
              ),

              child: FloatingActionButton(

                onPressed: overlayPortalController.toggle,
                backgroundColor: AppColors.accentPink,

                elevation: 10,
                
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusFull)
                ),

                child: OverlayPortal(
                  controller: overlayPortalController, 
                  overlayChildBuilder: (BuildContext context) {

                    return Column(
                      mainAxisSize: MainAxisSize.min,

                      children: [

                        Container(

                          margin: EdgeInsets.fromLTRB(0, screenHeight * 0.5, 0, 0),

                          height: screenHeight * 0.5,
                          width: screenWidth,

                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 255, 240, 245),
                            border: Border.all(color: Colors.white, width: 3),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(AppDimensions.radiusXxl),
                              topRight: Radius.circular(AppDimensions.radiusXxl)
                            ),
                          ),

                          child: Column(
                            mainAxisSize: MainAxisSize.max,

                            children: [

                              Text(
                                "HELLOO"
                              )
                            ],
                          )
                        )
                      ],
                    
                    );
                  },
                
                  child: Icon(Icons.add, color: Colors.white, size: AppDimensions.iconLg,)
                )
              ),
            ),

          )
        ],

      ), 

    );
  }
}

class HeartBorder extends ShapeBorder {
  final double widthFactor; // smaller = wider/fatter heart (try 0.05–0.15)

  const HeartBorder({this.widthFactor = 0.08});

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return getOuterPath(rect, textDirection: textDirection);
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    final path = Path();
    final width = rect.width;
    final height = rect.height;
    final left = rect.left;
    final top = rect.top;
    final lobe = widthFactor;
    final innerLobe = 0.30 + (0.15 - lobe); // keeps the dip curve proportional as lobe changes

    // Start at the top center dip of the heart
    path.moveTo(left + width * 0.5, top + height * 0.3);

    // Left lobe and left curve down to the bottom point
    path.cubicTo(
      left + width * 0.5, top + height * 0.08,
      left + width * lobe, top + height * 0.05,
      left + width * lobe, top + height * 0.4,
    );
    path.cubicTo(
      left + width * lobe, top + height * 0.65,
      left + width * innerLobe, top + height * 0.85,
      left + width * 0.5, top + height,
    );

    // Right curve up from the bottom tip to the right lobe
    path.cubicTo(
      left + width * (1 - innerLobe), top + height * 0.85,
      left + width * (1 - lobe), top + height * 0.65,
      left + width * (1 - lobe), top + height * 0.4,
    );
    path.cubicTo(
      left + width * (1 - lobe), top + height * 0.05,
      left + width * 0.5, top + height * 0.08,
      left + width * 0.5, top + height * 0.3,
    );

    path.close();
    return path;
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    // Leave empty if you just want the parent widget to fill the background color
  }

  @override
  ShapeBorder scale(double t) => HeartBorder(widthFactor: widthFactor);
}
