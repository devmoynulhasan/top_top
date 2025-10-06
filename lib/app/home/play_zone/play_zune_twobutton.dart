import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:top_top/app/home/play_zone/play_zune_selectmode.dart';
import 'package:top_top/config/app_colors.dart';
import 'package:top_top/config/imagesUrl.dart';

class PlayZuneTwobutton extends StatefulWidget {
  const PlayZuneTwobutton({super.key});

  @override
  State<PlayZuneTwobutton> createState() => _PlayZuneTwobuttonState();
}

class _PlayZuneTwobuttonState extends State<PlayZuneTwobutton> {
  int leftScore = 5;
  int rightScore = 3;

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
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.matchtype,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // First Team
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                ImagesLink.football_1,
                                width: 60,
                                height: 60,
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Raging Bulls FC',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Score Section
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Left Score Counter
                            _buildScoreCounter(
                              score: leftScore,
                              onIncrement: () {
                                setState(() {
                                  leftScore++;
                                });
                              },
                              onDecrement: () {
                                setState(() {
                                  if (leftScore > 0) leftScore--;
                                });
                              },
                            ),

                            // Colon separator
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                ':',
                                style: TextStyle(
                                  fontSize: 28,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            // Right Score Counter
                            _buildScoreCounter(
                              score: rightScore,
                              onIncrement: () {
                                setState(() {
                                  rightScore++;
                                });
                              },
                              onDecrement: () {
                                setState(() {
                                  if (rightScore > 0) rightScore--;
                                });
                              },
                            ),
                          ],
                        ),

                        // Second Team
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                ImagesLink.football_1,
                                width: 60,
                                height: 60,
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Thunder Strikers',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Timer positioned at the top center
                  Positioned(
                    top: -16,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.access_time, size: 16, color: Colors.grey),
                            SizedBox(width: 4),
                            Text(
                              '14:32',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10),

            // Tab Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TabBar(
                  indicator: BoxDecoration(
                    color: AppColors.matchtype,
                    borderRadius: BorderRadius.circular(1),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.grey.shade700,
                  labelStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  unselectedLabelStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                  ),
                  dividerColor: Colors.transparent,
                  tabs: [
                    Tab(text: 'Raging Bulls FC'),
                    Tab(text: 'Thunder Strikers'),
                  ],
                ),
              ),
            ),

            SizedBox(height: 10),

            // Tab Bar View
            Expanded(
              child: TabBarView(
                children: [
                  _ragingbulls(),
                  Center(child: Text('Thunder Strikers Content')),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextButton(
                onPressed: () {
                 Navigator.push(context,
                 MaterialPageRoute(builder: (context)=>PlayZuneSelectmode())
                 );
                },
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.matchtype,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text(
                  'Select MOTM & End Game',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
       SizedBox(height: 10,)
          ],
        ),
      ),
    );
  }

  Widget _buildScoreCounter({
    required int score,
    required VoidCallback onIncrement,
    required VoidCallback onDecrement,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(border: Border.all(color: Colors.black),
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Minus button
          GestureDetector(
            onTap: onDecrement,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.remove,
                size: 14,
                color: Colors.grey.shade700,
              ),
            ),
          ),

          SizedBox(width: 12),

          // Score number
          Text(
            score.toString(),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          SizedBox(width: 12),

          // Plus button
          GestureDetector(
            onTap: onIncrement,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Colors.teal,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.add,
                size: 14,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }



  Widget _ragingbulls() {
    // Player data list
    final List<Map<String, String>> players = [
      {'name': 'Hali', 'position': '8.9', 'rating': 'GK', 'image': ImagesLink.keeper},
      {'name': 'Ahmad', 'position': '7.3', 'rating': 'LB', 'image': ImagesLink.football_1},
      {'name': 'Mehmat', 'position': '8.2', 'rating': 'CB', 'image': ImagesLink.keeper},
      {'name': 'Ali', 'position': '8.9', 'rating': 'RB', 'image': ImagesLink.football_1},
      {'name': 'Umar', 'position': '7.8', 'rating': 'LN', 'image': ImagesLink.keeper},
      {'name': 'Kasim', 'position': '9.1', 'rating': 'DM', 'image': ImagesLink.football_1},
      {'name': 'Halit', 'position': '9.8', 'rating': 'DM', 'image': ImagesLink.keeper},
      {'name': 'Robert', 'position': '7.4', 'rating': 'DF', 'image': ImagesLink.football_1},
      {'name': 'Hasan', 'position': '8.3', 'rating': 'MF', 'image': ImagesLink.keeper},
    ];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Center(
              child: Text(
                'Formation: 3-4-1',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            SizedBox(height: 10),

            // Generate player cards
            ...List.generate(9, (index) {
              return Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey.shade300,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.all(8),
                    child: _buildPlayerCard(
                      number: '#${index + 1}',
                      name: players[index]['name']!,
                      position: players[index]['position']!,
                      rating: players[index]['rating']!,
                      imageAsset: players[index]['image']!,
                    ),
                  ),
                  if (index < 8) SizedBox(height: 10),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
  Widget _buildPlayerCard({
    required String number,
    required String name,
    required String position,
    required String rating,
    required String imageAsset,
  }) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left Section - Player Info
            Row(
              children: [
                // Player Number
                Text(
                  number,
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                SizedBox(width: 8),

                // Player Image with Rating and Position
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Player Image
                    Image.asset(
                      imageAsset,
                      height: 68.8,
                      width: 68.8,
                    ),

                    // Rating Badge (Top Right)
                    Positioned(
                      top: -5,
                      right: -6,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Text(
                          rating,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),

                    // Position Badge (Bottom Center)
                    Positioned(
                      bottom: 0,
                      left: 2,
                      right: 2,
                      child: Center(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.amber,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            position,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(width: 8),

                // Player Name
                Text(
                  name,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
                ),
              ],
            ),

             SizedBox(width: 20,),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildActionButton(ImagesLink.minus, '1'),
                    SizedBox(width: 8),
                    _buildActionButton(ImagesLink.minus2, '2'),
                    SizedBox(width: 8),
                    _buildActionButton(ImagesLink.add1, null),
                    SizedBox(width: 8),
                    _buildActionButton(ImagesLink.add2, '1'),
                    SizedBox(width: 8),
                    _buildActionButton(ImagesLink.iconfotboll, '1'),
                    SizedBox(width: 8),
                    _buildActionButton(ImagesLink.shous, '3'),
                    SizedBox(width: 8),
                    _buildActionButton(ImagesLink.defencefootboll,''),
                    SizedBox(width: 8),
                    _buildActionButton(ImagesLink.dabulhand, '4'),
                    SizedBox(width: 8),
                    _buildRatingBadge('8.5'),
                    SizedBox(width: 8),
                    _buildRatingBadge('9.0', isHighlighted: true),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRatingBadge(String rating, {bool isHighlighted = false}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: isHighlighted
            ? Color(0xFF10B981) // Darker green for highlighted
            : Color(0xFFD1FAE5), // Light green
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isHighlighted ? Color(0xFF059669) : Color(0xFF6EE7B7),
          width: 1.5,
        ),
      ),
      child: Text(
        rating,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: isHighlighted ? Colors.white : Color(0xFF047857),
        ),
      ),
    );
  }

// Reusable Action Button Widget
  Widget _buildActionButton(String iconAsset, String? badgeNumber) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Main Container with Shadow
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(border: Border.all(color: Colors.black12),

            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: SvgPicture.asset(
            iconAsset,
            height: 25,
            width: 25,
          ),
        ),

        // Rating Badge (Top Right) - Only if badgeNumber is provided
        if (badgeNumber != null)
          Positioned(
            top: -6,
            right: -6,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFFEF2F2),
                    Color(0xFFFEE2E2),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Color(0xFFFECACA),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFFEF4444).withOpacity(0.15),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                badgeNumber,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFDC2626),
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ),
      ],
    );
  }

}