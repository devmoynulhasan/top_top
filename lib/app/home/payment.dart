import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:top_top/config/app_colors.dart';
import 'package:top_top/config/imagesUrl.dart';

class Payment extends StatelessWidget {
  const Payment({super.key});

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
        body:  SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
              Container(
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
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
                        hintText: 'Search Player....',
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                      ),
                    ),
                  ),
                  // Search Icon
                  IconButton(
                    color: Colors.blue,
                    icon: const Icon(Icons.search),
                    onPressed: () {
                      // Add search action here
                    },
                  ),

                ],
              ),
            ),
            SizedBox(height: 20),
            // Team selection row with two columns
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // First section
                    Flexible(
                      child: GestureDetector(
                        onTap: (){
                          // showFilterBottomSheet(context);
                        },
                        child: Container(
                          color: Color.fromRGBO(238, 238, 238, 1),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  TextButton(
                                    onPressed: () {},
                                    child: Text('Filters'),
                                  ),
                                  Icon(Icons.arrow_drop_down),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Spacer between the sections
                    SizedBox(width: 10),

                    // Second section
                    Flexible(
                      child: Container(
                        color: Color.fromRGBO(238, 238, 238, 1),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextButton(
                                  onPressed: () {},
                                  child: Text('Sort'),
                                ),
                                Icon(Icons.arrow_drop_down),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
    ])
        )
        )
    )
    );
  }
}
