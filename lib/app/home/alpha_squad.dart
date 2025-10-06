import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:top_top/app/home/edit_team.dart';
import 'package:top_top/config/app_colors.dart';
import 'package:top_top/config/imagesUrl.dart';

import 'add_player.dart';

class AlphaSquad extends StatefulWidget {
  const AlphaSquad({super.key});

  @override
  _AlphaSquadState createState() => _AlphaSquadState();
}

class _AlphaSquadState extends State<AlphaSquad> {
  String selectedMatchType = '';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Alpha Squad FC'),
        ),
        body: Column(
          children: [
            // Header Container
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.matchtype,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Image.asset(
                            ImagesLink.star_footbal,
                            width: MediaQuery.of(context).size.width * 0.15,
                            height: 40,
                          ),
                          SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Alpha Squad FC',
                                  style: TextStyle(fontSize: 15, color: Colors.white)),
                              Text('@alphasquad_fc',
                                  style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 30),
                      Divider(
                        color: Colors.black,
                        thickness: 1,
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: _buildalphbutton(
                              'Total Match \n 11',
                              isSelected: selectedMatchType == 'Total Match \n 11',
                              onTap: () => setState(() => selectedMatchType = 'Total Match \n 11'),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: _buildalphbutton(
                              'W/D/L\n 5/2/4',
                              isSelected: selectedMatchType == 'W/D/L\n 5/2/4',
                              onTap: () => setState(() => selectedMatchType = 'W/D/L\n 5/2/4'),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: _buildalphbutton(
                              'Goals For/Against \n 23/21',
                              isSelected: selectedMatchType == 'Goals For/Against \n 23/21',
                              onTap: () => setState(() => selectedMatchType = 'Goals For/Against \n 23/21'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 10),

            // Tab Bar
            Container(
              color: Colors.white,
              child: TabBar(
                indicatorColor: Colors.teal,
                indicatorWeight: 2,
                labelColor: Colors.teal,
                unselectedLabelColor: Colors.grey.shade600,
                labelStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                unselectedLabelStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                tabs: [
                  Tab(text: 'Member'),
                  Tab(text: 'Match'),
                  Tab(text: 'Media'),
                ],
              ),
            ),

            // Tab Bar View - FIXED: Added all 3 tabs
            Expanded(
              child: TabBarView(
                children: [
                  _buildMembersTab(),
                  _buildMatchesTab(), // ADDED THIS
                  _buildMediaTab(),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget _buildMembersTab() {
    final List<Map<String, dynamic>> members = [
      {'name': 'Emir Yildiz', 'position': 'ST,AM', 'rating': '9.2'},
      {'name': 'Leyla Demir', 'position': 'ST,PM', 'rating': '8.8'},
      {'name': 'Emir Yildiz', 'position': 'ST,AM', 'rating': '8.5'},
      {'name': 'Mert Korkmaz', 'position': 'ST,AM', 'rating': '9.0'},
      {'name': 'Zeyn Arslan', 'position': 'ST,AM', 'rating': '8.7'},
      {'name': 'Ali Demirtas', 'position': 'ST,AM', 'rating': '8.7'},
      {'name': 'Sada Yolmaz', 'position': 'ST,AM', 'rating': '8.7'},
    ];

    return Container(
      color: Colors.grey.shade50,
      child: Column(
        children: [
          SizedBox(height: 10,),
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  itemCount: members.length,
                  itemBuilder: (context, index) {
                    final member = members[index];
                    return Container(
                      margin: EdgeInsets.only(bottom: 10),
                      child: _buildMemberItem(
                        memberName: member['name'],
                        position: member['position'],
                        rating: member['rating'],
                        onTap: () {},
                      ),
                    );
                  },
                ),
              ),
          GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>AddPlayer()));
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [Text('+Add more',style: TextStyle(color: Colors.blueAccent,fontWeight: FontWeight.w600),)],
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: SizedBox(
              width: double.infinity,
              child: InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) =>EditTeam()));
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
                    'Edit Team details',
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
          ),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: SizedBox(
              width: double.infinity,
              child: InkWell(
                onTap: () {
                  // Show confirmation dialog before deleting
                  _showDeleteConfirmation(context);
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.deletteam,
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
                    'Delete Team',
                    style: GoogleFonts.barlow(
                      color: Colors.red,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }

  // ADDED: Match tab implementation
  Widget _buildMatchesTab() {
    return Container(
      color: Colors.grey.shade50,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.sports_soccer, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Match History',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            SizedBox(height: 8),
            Text(
              'Team match history will appear here',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMediaTab() {
    return Container(
      color: Colors.grey.shade50,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.photo_library, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Media Gallery',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            SizedBox(height: 8),
            Text(
              'Team photos and videos will appear here',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMemberItem({
    required String memberName,
    required String position,
    required String rating,
    String? imageUrl,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: () {
        onTap();
        _showMemberDialog(context, memberName);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 2,
              offset: Offset(0, 1),
            ),
          ],
        ),
        height: 80,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Stack(
                  children: [
                    // Main image
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey.shade100,
                        border: Border.all(color: Colors.grey.shade300, width: 1),
                      ),
                      child: ClipOval(
                        child: imageUrl != null && imageUrl.isNotEmpty
                            ? Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              ImagesLink.person,
                              fit: BoxFit.cover,
                            );
                          },
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                value: loadingProgress.expectedTotalBytes != null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                    : null,
                              ),
                            );
                          },
                        )
                            : Image.asset(
                          ImagesLink.person,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    // Stack/Overlay image (badge/icon)
                    Positioned(
                      right: -5,
                      top: -5,
                      child: Container(
                        width: 25,
                        height: 25,
                        child: SvgPicture.asset(
                          ImagesLink.twemojifla,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 12),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      memberName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      position,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.amber.shade400,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  rating,
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

  void _showMemberDialog(BuildContext context, String memberName) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(

          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('View Player', style: TextStyle(color: Colors.black)),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Implement assign as captain
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('$memberName assigned as captain')),
                );
              },
              child: Text('Assign as Captain', style: TextStyle(color: Colors.black)),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // _showRemovePlayerConfirmation(context, memberName);
              },
              child: Text('Remove Player', style: TextStyle(color: Colors.black)),
            ),
          ],
        );
      },
    );
  }

  // void _showRemovePlayerConfirmation(BuildContext context, String memberName) {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         title: Text('Remove Player'),
  //         content: Text('Are you sure you want to remove $memberName from the team?'),
  //         actions: <Widget>[
  //           TextButton(
  //             onPressed: () => Navigator.of(context).pop(),
  //             child: Text('Cancel'),
  //           ),
  //           TextButton(
  //             onPressed: () {
  //               Navigator.of(context).pop();
  //               ScaffoldMessenger.of(context).showSnackBar(
  //                 SnackBar(content: Text('$memberName removed from team')),
  //               );
  //             },
  //             child: Text('Remove', style: TextStyle(color: Colors.red)),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Success Icon
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                     color: Colors.green.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: SvgPicture.asset(ImagesLink.group),
                ),
                SizedBox(height: 24),

                // Success Title
                Text(
                  'Remove Player?',
                  style: GoogleFonts.barlow(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 12),

                // Success Message
                Text(
                  'This will permanently remove the player from your roster and deny them access to team info and matches.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.barlow(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                  ),
                ),
                SizedBox(height: 24),

                // Share on Whatsapp Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // Close dialog
                      // Open Whatsapp or another action
                      // Your WhatsApp sharing code here
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.cont_three_iconColor,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Remove Player',
                      style: GoogleFonts.barlow(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),

                // Not Now Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // Close dialog
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Not Now',
                      style: GoogleFonts.barlow(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }


  Widget _buildalphbutton(String title,
      {required bool isSelected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xFF51e0a7),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}