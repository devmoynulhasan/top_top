import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:top_top/app/home/Lobbies.dart';
import 'package:top_top/app/home/payment.dart';
import 'package:top_top/config/app_colors.dart';
import 'package:top_top/config/imagesUrl.dart';

import 'play_zone/play_zone.dart';

class dashborad_screen extends StatefulWidget {
  const dashborad_screen({super.key});

  @override
  _dashborad_screenState createState() => _dashborad_screenState();
}

class _dashborad_screenState extends State<dashborad_screen> {
  int _currentIndex = 0; // Default index is 0



  final List<Widget> _screens = [
    dashboard(),
    Lobbies(),
    PlayZone(),
    Payment(),
    Satellite(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex, // Track the selected index
        onTap: (index) {
          setState(() {
            _currentIndex = index; // Change the index on item click
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Dashboard', // Empty label to remove text below the icon
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Lobbies', // Empty label to remove text below the icon
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pie_chart),
            label: 'Play Zone', // Empty label to remove text below the icon
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.payment),
            label: 'Payments', // Empty label to remove text below the icon
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.satellite),
            label: 'Profile', // Empty label to remove text below the icon
          ),
        ],
        selectedItemColor: Colors.green, // Change the color of the selected item
        unselectedItemColor: Colors.grey, // Color for unselected items
      ),
    );
  }

  // Function to get the page title based on the selected index
  String _getPageTitle() {
    switch (_currentIndex) {
      case 0:
        return 'Home';
      case 1:
        return 'Search';
      case 2:
        return 'Performance';
      case 3:
        return 'Profile';
      case 4:
        return 'satellite';
      default:
        return '';
    }
  }
}







class dashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Logo section
            Image.asset(
              ImagesLink.logo,
              width: MediaQuery.of(context).size.width * 0.09,
            ),
            Flexible(
              child: SvgPicture.asset(ImagesLink.notification),
            ),
          ],
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Column(
           children: [
             Padding(
               padding: const EdgeInsets.all(16.0),
               child: Container(
                 height: 48,
                 decoration: BoxDecoration(
                   color: AppColors.bgColor,
                   borderRadius: BorderRadius.circular(8),
                 ),
                 child: Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     // TextField inside Row
                     Expanded(
                       child: TextField(
                         style: const TextStyle(
                           fontSize: 18,
                           fontWeight: FontWeight.w500,
                           color: Colors.black54,
                         ),
                         decoration: const InputDecoration(
                           border: InputBorder.none,
                           contentPadding: EdgeInsets.symmetric(
                             horizontal: 16,
                             vertical: 16,
                           ),
                         ),
                       ),
                     ),
                     // Search Icon
                     IconButton(
                       icon: const Icon(Icons.search),
                       onPressed: () {
                         // Add search action here
                       },
                     ),
                   ],
                 ),
               ),
             ),
             Padding(
               padding: const EdgeInsets.symmetric(horizontal: 16.0),
               child: Align(
                 alignment: Alignment.centerLeft,
                 child: Text(
                   'Today Matches',
                   style: GoogleFonts.barlow(
                     fontSize: 20,
                     fontWeight: FontWeight.w600,
                     color: Colors.black87,
                   ),
                 ),
               ),
             ),
             Card(
               elevation: 1,
               child: Container(
                 height: 150,
                 width: double.infinity,
                 padding: EdgeInsets.all(8.0),
                 child: Column(
                   children: [
                     Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       children: [
                         // Left Column
                         Expanded(
                           flex: 2,
                           child: Column(
                             mainAxisAlignment: MainAxisAlignment.center,
                             crossAxisAlignment: CrossAxisAlignment.center,
                             children: [
                               Image.asset(
                                 ImagesLink.football_1,
                                 width: MediaQuery.of(context).size.width * 0.15, // Reduced from 0.2
                                 height: 40, // Reduced from 50
                               ),
                               SizedBox(height: 4),
                               Text(
                                 'Raging Bulls FC',
                                 textAlign: TextAlign.center,
                                 style: TextStyle(fontSize: 12),
                               ),
                             ],
                           ),
                         ),
        
                         // Center Column
                         Expanded(
                           flex: 5,
                           child: Column(
                             children: [

                               Container(
                                 width: 100,
                                 height: 32,
                                 decoration: BoxDecoration(
                                   color: AppColors.cont_three_iconColor,
                                   borderRadius: BorderRadius.circular(8), // Rounded corners
                                   boxShadow: [
                                     BoxShadow(
                                       color: Colors.black.withOpacity(0.1),
                                       blurRadius: 2,
                                       offset: Offset(0, 1),
                                     ),
                                   ],
                                 ),
                                 child: Row(
                                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                   children: [
                                     SvgPicture.asset(
                                       ImagesLink.whistleLogo,
                                       width: 18,
                                       height: 18,
                                       color: Colors.white, // White color for icons
                                     ),
                                     SvgPicture.asset(
                                       ImagesLink.videoLogo,
                                       width: 18,
                                       height: 18,
                                       color: Colors.white, // White color for icons
                                     ),
                                     SvgPicture.asset(
                                       ImagesLink.handLogo,
                                       width: 18,
                                       height: 18,
                                       color: Colors.white, // White color for icons
                                     ),
                                   ],
                                 ),
                               ),
        
        
                               SizedBox(height: 4),
                               Text(
                                 '22 jul 2025',
                                 style: TextStyle(fontSize: 11),
                               ),
                               Text(
                                 'VS',
                                 style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                               ),
                             ],
                           ),
                         ),
        
                         // Right Column
                         Expanded(
                           flex: 2,
                           child: Column(
                             mainAxisAlignment: MainAxisAlignment.center,
                             crossAxisAlignment: CrossAxisAlignment.center,
                             children: [
                               Image.asset(
                                 ImagesLink.football,
                                 width: MediaQuery.of(context).size.width * 0.15, // Reduced from 0.2
                                 height: 40, // Reduced from 50
                               ),
                               SizedBox(height: 4),
                               Text(
                                 'Thunder Striker',
                                 textAlign: TextAlign.center,
                                 style: TextStyle(fontSize: 12),
                               ),
                             ],
                           ),
                         ),
                       ],
                     ),
                     SizedBox(height: 8), // Reduced from 10
                     Divider(
                       color: Colors.grey.shade300,
                       thickness: 1,
                     ),
                     SizedBox(height: 10),
        
                     // Bottom info row with better spacing
                     SingleChildScrollView(
                       scrollDirection: Axis.horizontal,
                       child: Row(
                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                         children: [
                           _buildInfoItem(ImagesLink.location_icons, 'New Westburry'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.clock_icons, '05:45 PM'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.timer_icons, '60 Minutes'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.flag_icons, '7v7'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.ticket_icons, '\$13'),
                           SizedBox(width: 8),
                           _buildJoinedInfo(),
                         ],
                       ),
                     )
        
                   ],
                 ),
               ),
             ),
             SizedBox(height: 16,),
             Column(
               children: [
                 Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Padding(
                       padding: const EdgeInsets.symmetric(horizontal: 16.0),
                       child: Align(
                         alignment: Alignment.centerLeft,
                         child: Text(
                           'Assigned Matches',
                           style: GoogleFonts.barlow(
                             fontSize: 20,
                             fontWeight: FontWeight.w600,
                             color: Colors.black87,
                           ),
                         ),
                       ),
                     ),
                     Padding(
                       padding: const EdgeInsets.symmetric(horizontal: 16.0),
                       child: Align(
                         alignment: Alignment.centerLeft,
                         child: Text(
                           'See all',
                           style: GoogleFonts.barlow(
                             fontSize: 16,
                             fontWeight: FontWeight.w600,
                             color: AppColors.cont_three_iconColor,
                           ),
                         ),
                       ),
                     ),
                   ],
                 ),
               ],
             ),
             Card(
               elevation: 1,
               child: Container(
                 height: 150,
                 width: double.infinity,
                 padding: EdgeInsets.all(8.0),
                 child: Column(
                   children: [
                     Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       children: [
                         // Left Column
                         Expanded(
                           flex: 2,
                           child: Column(
                             mainAxisAlignment: MainAxisAlignment.center,
                             crossAxisAlignment: CrossAxisAlignment.center,
                             children: [
                               Image.asset(
                                 ImagesLink.football_1,
                                 width: MediaQuery.of(context).size.width * 0.15, // Reduced from 0.2
                                 height: 40, // Reduced from 50
                               ),
                               SizedBox(height: 4),
                               Text(
                                 'Raging Bulls FC',
                                 textAlign: TextAlign.center,
                                 style: TextStyle(fontSize: 12),
                               ),
                             ],
                           ),
                         ),

                         // Center Column
                         Expanded(
                           flex: 5,
                           child: Column(
                             children: [

                               Container(
                                 width: 100,
                                 height: 32,
                                 decoration: BoxDecoration(
                                   color: AppColors.cont_three_iconColor,
                                   borderRadius: BorderRadius.circular(8), // Rounded corners
                                   boxShadow: [
                                     BoxShadow(
                                       color: Colors.black.withOpacity(0.1),
                                       blurRadius: 2,
                                       offset: Offset(0, 1),
                                     ),
                                   ],
                                 ),
                                 child: Row(
                                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                   children: [
                                     SvgPicture.asset(
                                       ImagesLink.whistleLogo,
                                       width: 18,
                                       height: 18,
                                       color: Colors.white, // White color for icons
                                     ),

                                   ],
                                 ),
                               ),


                               SizedBox(height: 4),
                               Text(
                                 '22 jul 2025',
                                 style: TextStyle(fontSize: 11),
                               ),
                               Text(
                                 'VS',
                                 style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                               ),
                             ],
                           ),
                         ),

                         // Right Column
                         Expanded(
                           flex: 2,
                           child: Column(
                             mainAxisAlignment: MainAxisAlignment.center,
                             crossAxisAlignment: CrossAxisAlignment.center,
                             children: [
                               Image.asset(
                                 ImagesLink.football,
                                 width: MediaQuery.of(context).size.width * 0.15, // Reduced from 0.2
                                 height: 40, // Reduced from 50
                               ),
                               SizedBox(height: 4),
                               Text(
                                 'Thunder Striker',
                                 textAlign: TextAlign.center,
                                 style: TextStyle(fontSize: 12),
                               ),
                             ],
                           ),
                         ),
                       ],
                     ),
                     SizedBox(height: 8), // Reduced from 10
                     Divider(
                       color: Colors.grey.shade300,
                       thickness: 1,
                     ),
                     SizedBox(height: 10),

                     // Bottom info row with better spacing
                     SingleChildScrollView(
                       scrollDirection: Axis.horizontal,
                       child: Row(
                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                         children: [
                           _buildInfoItem(ImagesLink.location_icons, 'New Westburry'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.clock_icons, '05:45 PM'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.timer_icons, '60 Minutes'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.flag_icons, '7v7'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.ticket_icons, '\$13'),
                           SizedBox(width: 8),
                           _buildJoinedInfo(),
                         ],
                       ),
                     )

                   ],
                 ),
               ),
             ),
             SizedBox(height: 10,),
             Card(
               elevation: 1,
               child: Container(
                 height: 150,
                 width: double.infinity,
                 padding: EdgeInsets.all(8.0),
                 child: Column(
                   children: [
                     Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       children: [
                         // Left Column
                         Expanded(
                           flex: 2,
                           child: Column(
                             mainAxisAlignment: MainAxisAlignment.center,
                             crossAxisAlignment: CrossAxisAlignment.center,
                             children: [
                               Image.asset(
                                 ImagesLink.football_1,
                                 width: MediaQuery.of(context).size.width * 0.15, // Reduced from 0.2
                                 height: 40, // Reduced from 50
                               ),
                               SizedBox(height: 4),
                               Text(
                                 'Raging Bulls FC',
                                 textAlign: TextAlign.center,
                                 style: TextStyle(fontSize: 12),
                               ),
                             ],
                           ),
                         ),

                         // Center Column
                         Expanded(
                           flex: 5,
                           child: Column(
                             children: [

                               Container(
                                 width: 100,
                                 height: 32,
                                 decoration: BoxDecoration(
                                   color: AppColors.cont_three_iconColor,
                                   borderRadius: BorderRadius.circular(8), // Rounded corners
                                   boxShadow: [
                                     BoxShadow(
                                       color: Colors.black.withOpacity(0.1),
                                       blurRadius: 2,
                                       offset: Offset(0, 1),
                                     ),
                                   ],
                                 ),
                                 child: Row(
                                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                   children: [
                                     SvgPicture.asset(
                                       ImagesLink.whistleLogo,
                                       width: 18,
                                       height: 18,
                                       color: Colors.white, // White color for icons
                                     ),
                                     SvgPicture.asset(
                                       ImagesLink.videoLogo,
                                       width: 18,
                                       height: 18,
                                       color: Colors.white, // White color for icons
                                     ),

                                   ],
                                 ),
                               ),


                               SizedBox(height: 4),
                               Text(
                                 '22 jul 2025',
                                 style: TextStyle(fontSize: 11),
                               ),
                               Text(
                                 'VS',
                                 style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                               ),
                             ],
                           ),
                         ),

                         // Right Column
                         Expanded(
                           flex: 2,
                           child: Column(
                             mainAxisAlignment: MainAxisAlignment.center,
                             crossAxisAlignment: CrossAxisAlignment.center,
                             children: [
                               Image.asset(
                                 ImagesLink.football,
                                 width: MediaQuery.of(context).size.width * 0.15, // Reduced from 0.2
                                 height: 40, // Reduced from 50
                               ),
                               SizedBox(height: 4),
                               Text(
                                 'Thunder Striker',
                                 textAlign: TextAlign.center,
                                 style: TextStyle(fontSize: 12),
                               ),
                             ],
                           ),
                         ),
                       ],
                     ),
                     SizedBox(height: 8), // Reduced from 10
                     Divider(
                       color: Colors.grey.shade300,
                       thickness: 1,
                     ),
                     SizedBox(height: 10),

                     // Bottom info row with better spacing
                     SingleChildScrollView(
                       scrollDirection: Axis.horizontal,
                       child: Row(
                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                         children: [
                           _buildInfoItem(ImagesLink.location_icons, 'New Westburry'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.clock_icons, '05:45 PM'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.timer_icons, '60 Minutes'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.flag_icons, '7v7'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.ticket_icons, '\$13'),
                           SizedBox(width: 8),
                           _buildJoinedInfo(),
                         ],
                       ),
                     )

                   ],
                 ),
               ),
             ),
             SizedBox(height: 10,),
             Card(
               elevation: 1,
               child: Container(
                 height: 150,
                 width: double.infinity,
                 padding: EdgeInsets.all(8.0),
                 child: Column(
                   children: [
                     Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       children: [
                         // Left Column
                         Expanded(
                           flex: 2,
                           child: Column(
                             mainAxisAlignment: MainAxisAlignment.center,
                             crossAxisAlignment: CrossAxisAlignment.center,
                             children: [
                               Image.asset(
                                 ImagesLink.football_1,
                                 width: MediaQuery.of(context).size.width * 0.15, // Reduced from 0.2
                                 height: 40, // Reduced from 50
                               ),
                               SizedBox(height: 4),
                               Text(
                                 'Raging Bulls FC',
                                 textAlign: TextAlign.center,
                                 style: TextStyle(fontSize: 12),
                               ),
                             ],
                           ),
                         ),

                         // Center Column
                         Expanded(
                           flex: 5,
                           child: Column(
                             children: [

                               Container(
                                 width: 100,
                                 height: 32,
                                 decoration: BoxDecoration(
                                   color: AppColors.cont_three_iconColor,
                                   borderRadius: BorderRadius.circular(8), // Rounded corners
                                   boxShadow: [
                                     BoxShadow(
                                       color: Colors.black.withOpacity(0.1),
                                       blurRadius: 2,
                                       offset: Offset(0, 1),
                                     ),
                                   ],
                                 ),
                                 child: Row(
                                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                   children: [
                                     SvgPicture.asset(
                                       ImagesLink.whistleLogo,
                                       width: 18,
                                       height: 18,
                                       color: Colors.white, // White color for icons
                                     ),
                                     SvgPicture.asset(
                                       ImagesLink.videoLogo,
                                       width: 18,
                                       height: 18,
                                       color: Colors.white, // White color for icons
                                     ),
                                   ],
                                 ),
                               ),


                               SizedBox(height: 4),
                               Text(
                                 '22 jul 2025',
                                 style: TextStyle(fontSize: 11),
                               ),
                               Text(
                                 'VS',
                                 style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                               ),
                             ],
                           ),
                         ),

                         // Right Column
                         Expanded(
                           flex: 2,
                           child: Column(
                             mainAxisAlignment: MainAxisAlignment.center,
                             crossAxisAlignment: CrossAxisAlignment.center,
                             children: [
                               Image.asset(
                                 ImagesLink.football,
                                 width: MediaQuery.of(context).size.width * 0.15, // Reduced from 0.2
                                 height: 40, // Reduced from 50
                               ),
                               SizedBox(height: 4),
                               Text(
                                 'Thunder Striker',
                                 textAlign: TextAlign.center,
                                 style: TextStyle(fontSize: 12),
                               ),
                             ],
                           ),
                         ),
                       ],
                     ),
                     SizedBox(height: 8), // Reduced from 10
                     Divider(
                       color: Colors.grey.shade300,
                       thickness: 1,
                     ),
                     SizedBox(height: 10),

                     // Bottom info row with better spacing
                     SingleChildScrollView(
                       scrollDirection: Axis.horizontal,
                       child: Row(
                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                         children: [
                           _buildInfoItem(ImagesLink.location_icons, 'New Westburry'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.clock_icons, '05:45 PM'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.timer_icons, '60 Minutes'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.flag_icons, '7v7'),
                           SizedBox(width: 8),
                           _buildInfoItem(ImagesLink.ticket_icons, '\$13'),
                           SizedBox(width: 8),
                           _buildJoinedInfo(),
                         ],
                       ),
                     )

                   ],
                 ),
               ),
             ),
             SizedBox(height: 10,),
             Padding(
               padding: const EdgeInsets.symmetric(horizontal: 10.0),
               child: SizedBox(
                 width: double.infinity,
                 child: InkWell(
                   onTap: () {

                   },
                   borderRadius: BorderRadius.circular(8),
                   child: Container(
                     padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                     decoration: BoxDecoration(
                       color: AppColors.cont_three_iconColor,
                       borderRadius: BorderRadius.circular(8),
                       boxShadow: [
                         BoxShadow(
                           color: Colors.black.withOpacity(0.1),
                           blurRadius: 4,
                           offset: Offset(0, 2),
                         ),
                       ],
                     ),
                     child: Text(
                       'Create Lobby',
                       style: GoogleFonts.barlow(
                         color: Colors.white,
                         fontSize: 16,
                         fontWeight: FontWeight.w600,
                       ),
                       textAlign: TextAlign.center,
                     ),
                   ),
                 ),
               ),
             )
           ],
         ),
      ),
    );


  }
}



Widget _buildInfoItem(String iconPath, String text) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      SvgPicture.asset(
        iconPath,
        width: 16,
        height: 16,
      ),
      SizedBox(width: 4),
      Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 11,
        ),
      ),
    ],
  );
}

// Helper method for joined info
Widget _buildJoinedInfo() {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      SvgPicture.asset(
        ImagesLink.profile_icons,
        width: 16,
        height: 16,
      ),
      SizedBox(width: 4),
      Text(
        '5/',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 11,
        ),
      ),
      Text('18 joined',style: TextStyle(fontSize: 11),)
    ],
  );
}






// class Payments extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Center(child: Text('Profile Page', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)));
//   }
// }

class Satellite extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Satellite Page', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)));
  }
}


