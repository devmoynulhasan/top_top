import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:top_top/config/imagesUrl.dart';
import 'package:top_top/config/app_colors.dart';

import 'alpha_squad.dart';
import 'create_lobby.dart';

class Lobbies extends StatelessWidget {
  const Lobbies({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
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
          elevation: 0,
          backgroundColor: Colors.white,
        ),
        body: Column(
          children: [
            // Custom TabBar design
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
                  Tab(text: 'Matches'),
                  Tab(text: 'Teams'),
                ],
              ),
            ),
            // TabBarView content
            Expanded(
              child: TabBarView(
                children: [
                  _buildLobbiesTab(context),
                  _buildTeamsTab(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLobbiesTab(BuildContext context) {
    return Container(
      color: Colors.grey.shade50,
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: AppColors.whistleColor,
            height: 450,
            width: double.infinity,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    ImagesLink.glass,
                    width: 250,
                    height: 200,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'No Lobbies Yet',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'Start by creating a match lobby to manage teams track state and get the game rolling',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CreateLobby()),
                      );
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.green,
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 2,
                    ),
                    child: Text(
                      'Create Lobby',
                      style: GoogleFonts.barlow(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTeamsTab(BuildContext context) {
    // Sample team data with unique images for each team
    final List<Map<String, dynamic>> teams = [
      {'image': ImagesLink.lobbiyimag1, 'name': 'Stormbreakers 11', 'matches': '3 Matches', 'rating': '9.5'},
      {'image': ImagesLink.lobbiyimag2, 'name': 'Thunder Bolts', 'matches': '5 Matches', 'rating': '8.7'},
      {'image': ImagesLink.lobbiyimag3, 'name': 'Fire Dragons', 'matches': '2 Matches', 'rating': '9.2'},
      {'image': ImagesLink.lobbiyimag4, 'name': 'Lightning Warriors', 'matches': '4 Matches', 'rating': '8.9'},
      {'image': ImagesLink.lobbiyimag5, 'name': 'Storm Riders', 'matches': '1 Match', 'rating': '7.8'},
      {'image': ImagesLink.lobbiyimag6, 'name': 'Phoenix Squad', 'matches': '6 Matches', 'rating': '9.1'},
      {'image': ImagesLink.lobbiyimag7, 'name': 'Eagle Eyes', 'matches': '3 Matches', 'rating': '8.4'},
    ];

    return Container(
      color: Colors.grey.shade50,
      child: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.bgColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.black54,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Search teams...',
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                      ),
                    ),
                  ),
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

          // Teams List
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: teams.length,
              separatorBuilder: (context, index) => SizedBox(height: 10),
              itemBuilder: (context, index) {
                final team = teams[index];
                return _buildTeamItem(
                  context: context,
                  teamName: team['name'],
                  matchCount: team['matches'],
                  rating: team['rating'],
                  image: team['image'],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AlphaSquad()),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTeamItem({
    required BuildContext context,
    required String teamName,
    required String matchCount,
    required String rating,
    required String image,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.white,
        height: 80,
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.shade100,
                    border: Border.all(color: Colors.grey.shade300, width: 1),
                  ),
                  child: ClipOval(
                    child: Padding(
                      padding: EdgeInsets.all(4),
                      child: Image.asset(
                        image,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 12),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      teamName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      matchCount,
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
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}