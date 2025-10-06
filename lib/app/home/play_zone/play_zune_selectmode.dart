import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:top_top/config/app_colors.dart';
import 'package:top_top/config/imagesUrl.dart';

class PlayZuneSelectmode extends StatefulWidget {
  const PlayZuneSelectmode({super.key});

  @override
  State<PlayZuneSelectmode> createState() => _PlayZuneSelectmodeState();
}

class _PlayZuneSelectmodeState extends State<PlayZuneSelectmode> {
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
                  _showMotmDialog(context);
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


  void _showMotmDialog(BuildContext context) {
    String? selectedPlayer;
    String searchQuery = '';

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: StatefulBuilder(
            builder: (context, setState) {
              return Container(
                padding: EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Top Icon
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Color(0xFF10B981),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFF10B981).withOpacity(0.3),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: SvgPicture.asset(
                        ImagesLink.star,

                      ),
                    ),

                    SizedBox(height: 20),

                    // Title
                    Text(
                      'Select Man of the Match',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 12),

                    // Description
                    Text(
                      'Choose the player who made the biggest impact in today\'s game.\nYour pick will be highlighted in the post-match summary.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 20),

                    // Search Field
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Kas',
                        hintStyle: TextStyle(color: Colors.grey),
                        suffixIcon: Icon(Icons.search, color: Color(0xFF10B981)),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Color(0xFF10B981)),
                        ),
                      ),
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                        });
                      },
                    ),

                    SizedBox(height: 20),

                    // Player Card
                    GestureDetector(

                      child: Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: selectedPlayer == 'Kasim'
                              ? Color(0xFF10B981).withOpacity(0.1)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: selectedPlayer == 'Kasim'
                                ? Color(0xFF10B981)
                                : Colors.grey.shade300,
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          children: [
                            // Player Number
                            Text(
                              '#6',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            SizedBox(width: 12),

                            // Player Image with Badge
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                CircleAvatar(
                                  radius: 25,
                                  backgroundImage: AssetImage(ImagesLink.football_1),
                                ),
                                Positioned(
                                  bottom: -2,
                                  left: 0,
                                  right: 0,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 2,
                                      vertical: 1
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.amber,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      'DM',
                                      style: TextStyle(
                                        fontSize: 8,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(width: 12),

                            // Player Name
                            Expanded(
                              child: Text(
                                'Kasim',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),

                            // Stats Icons
                            Row(
                              children: [
                                SvgPicture.asset(
                                  ImagesLink.iconfotboll,
                                  width: 24,
                                  height: 24,
                                  color: Color(0xFF10B981).withOpacity(0.6),
                                ),
                                SizedBox(width: 8),
                                SvgPicture.asset(
                                  ImagesLink.shous,
                                  width: 24,
                                  height: 24,
                                  color: Color(0xFF10B981).withOpacity(0.6),
                                ),
                                SizedBox(width: 8),
                                SvgPicture.asset(
                                  ImagesLink.defencefootboll,
                                  width: 24,
                                  height: 24,
                                  color: Color(0xFF10B981).withOpacity(0.6),
                                ),
                              ],
                            ),

                            SizedBox(width: 12),

                            // Rating
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: Color(0xFF10B981),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '9.0',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 24),

                    // Next Button
                    GestureDetector(
                      onTap: () {
                        setState(() {
                           selectedPlayer = 'Kasim';
                        });
                      },
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: selectedPlayer != null
                              ? () {
                            Navigator.pop(context);
                            _endGame();
                          }
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF10B981),
                            disabledBackgroundColor: Color(0xFF10B981),
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            'Next',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  void _endGame() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Top Icon
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Color(0xFF10B981),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF10B981).withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      ImagesLink.folderimage,
                      width: 40,
                      height: 40,
                      color: Colors.white,
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Title
                Text(
                  'Select Man of the Match',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 12),

                // Description
                Text(
                  'Choose the player who made the biggest impact in today\'s game.\nYour pick will be highlighted in the post-match summary.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 20),

                // Image Upload Container
                Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.grey.shade300,
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        ImagesLink.editimage,
                        width: 40,
                        height: 40,
                        color: AppColors.matchtype,
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Browse ',
                            style: TextStyle(
                              fontSize: 15,
                              color: AppColors.matchtype,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'Your file',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Image Only',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                // Apply Changes Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF10B981),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      _showAddMatchNotesDialog();
                      // Apply changes logic here
                    },
                    child: Text(
                      'Apply changes',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 12),

                // Not Now Button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: BorderSide(color: Colors.grey.shade300),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      _showAddMatchNotesDialog();
                    },
                    child: Text(
                      'Not now',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700,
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



  void _showAddMatchNotesDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
              // Top Icon
              Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Color(0xFF10B981),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.note_add,
                color: Colors.white,
                size: 30,
              ),
            ),

            SizedBox(height: 16),

            // Title
            Text(
              'Add Match Notes',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 8),

            // Description
            Text(
              'Something unexpected happen? Leave a quick comment for future reference – it ll be stored with the match details.',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 16),

          // Remarks Label
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Remarks',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ),

          SizedBox(height: 8),

          // Text Field
          TextField(
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Write your comment here...',
              hintStyle: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 13,
              ),
              filled: true,
              fillColor: Colors.grey.shade50,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: Colors.grey.shade300,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: Colors.grey.shade300,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: Color(0xFF10B981),
                  width: 2,
                ),
              ),
            ),
          ),

          SizedBox(height: 20),

          // Apply Changes Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF10B981),
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              onPressed: () {
                Navigator.pop(context);
                _showSuccessDialog();
                // Save match notes logic here
              },
              child: Text(
                'Apply changes',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          SizedBox(height: 12),

          // Not Now Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'Not now',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade700,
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



  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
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
                  child: SvgPicture.asset(ImagesLink.lobby),
                ),
                SizedBox(height: 24),

                // Success Title
                Text(
                  'Close Lobby',
                  style: GoogleFonts.barlow(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 12),

                // Success Message
                Text(
                  'No further edits will be allowed once closed. Make sure all stats and media are uploaded before proceeding.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.barlow(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                  ),
                ),
                SizedBox(height: 24),

                // OK Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // Close dialog
                      // Optional: Navigate to another screen or perform other actions
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.cont_three_iconColor,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Close Lobby',
                      style: GoogleFonts.barlow(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10,),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // Close dialog
                      // Optional: Navigate to another screen or perform other actions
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

}








