import 'package:flutter/material.dart';
import 'package:top_top/app/home/play_zone/play_zune_twobutton.dart';
import 'package:top_top/config/app_colors.dart';
import 'package:top_top/config/imagesUrl.dart';

class OverView extends StatefulWidget {
  const OverView({super.key});

  @override
  _OverViewState createState() => _OverViewState();
}

class _OverViewState extends State<OverView> {
  bool _isPrivate = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          height: 750,
          width: double.infinity,
          color: Color(0xFFFEFEFE), // equivalent to rgba(254, 254, 254, 1)
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(children: [Text('Date/Time',style: TextStyle(fontWeight: FontWeight.w600),)],),
                    Column(children: [Text('Friday, July 26 · 7:30 PM')],)
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(children: [Text('Match Type',style: TextStyle(fontWeight: FontWeight.w600),)],),
                    Column(children: [Text('9v9')],)
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(children: [Text('Players',style: TextStyle(fontWeight: FontWeight.w600),)],),
                    Column(children: [Text('18/18 joined')],)
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(children: [Text('Host',style: TextStyle(fontWeight: FontWeight.w600),)],),
                    Column(children: [Text('Kimber Frankley')],)
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(children: [Text('Price',style: TextStyle(fontWeight: FontWeight.w600),)],),
                    Column(children: [Text('\$13')],)
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(children: [Text('Camera',style: TextStyle(fontWeight: FontWeight.w600),)],),
                    Column(children: [Text('Yes')],)
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(children: [Text('Referee',style: TextStyle(fontWeight: FontWeight.w600),)],),
                    Column(children: [Text('No')],)
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(children: [Text('Match Privacy',style: TextStyle(fontWeight: FontWeight.w600),)],),
                    Column(children: [
                      Row(
                        children: [

                          Column(children: [
                            Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        _isPrivate ? 'Public' : 'Public',
                                      ),
                                      SizedBox(width: 5,),
                                      Switch(
                                        value: _isPrivate,
                                        onChanged: (bool value) {
                                          setState(() {
                                            _isPrivate = value;
                                          });
                                        },
                                        activeColor: Colors.green,
                                        inactiveThumbColor: Colors.grey,
                                      ),

                                    ],
                                  ),
                                ],
                              ),
                            )
                          ],),
                        ],
                      )
                    ],),

                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(children: [Text('Referee',style: TextStyle(fontWeight: FontWeight.w600),)],),
                    Column(children: [Text('No')],)
                  ],
                ),
                SizedBox(height: 8,),
                Column(children: [
                  // Image.asset(ImagesLink.maplocation,width: double.infinity,)
                ],),
                SizedBox(height: 150,),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.matchtype,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: TextButton(
                    onPressed: () {
                       Navigator.push(context, MaterialPageRoute(
                           builder: (context) => PlayZuneTwobutton()
                       ));
                    },
                    child: Text(
                      'Start Match',
                      style: TextStyle(
                        color: Colors.white, // Text color
                        fontSize: 16, // Text size
                        fontWeight: FontWeight.bold, // Font weight (optional)
                      ),
                    ),
                  ),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
