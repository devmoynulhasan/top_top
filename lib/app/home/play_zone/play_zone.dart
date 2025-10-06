import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:top_top/config/app_colors.dart';
import 'package:top_top/config/imagesUrl.dart';

import 'over_view.dart';

class PlayZone extends StatelessWidget {
  const PlayZone({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // First Team Image and Name
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          ImagesLink.football_1,
                          width: 90,
                          height: 90,
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Raging Bulls FC',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),

                    // VS Text
                    Text(
                      'VS',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 25,
                      ),
                    ),

                    // Second Team Image and Name
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          ImagesLink.football_1,
                          width: 90,
                          height: 90,
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Thunder Strikers',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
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
                  Tab(text: 'Overview'),
                  Tab(text: 'Team'),
                  Tab(text: 'Media'),
                ],
              ),
            ),

            // Tab Bar View - Now with Expanded
            Expanded(
              child: TabBarView(
                children: [
                  // Overview Tab
                  OverView(),

                  // Team Tab
                  Center(
                    child: Text('Match Content'),
                  ),
                  // Media Tab
                  Center(
                    child: Text('Media Content'),
                  ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}