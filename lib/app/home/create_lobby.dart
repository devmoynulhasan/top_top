import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:top_top/app/home/scend_create_lobby.dart';
import 'package:top_top/config/app_colors.dart';

class CreateLobby extends StatefulWidget {
  const CreateLobby({super.key});

  @override
  _CreateLobbyState createState() => _CreateLobbyState();
}

class _CreateLobbyState extends State<CreateLobby> {
  String selectedMatchType = '';  // Match type
  String selectedPrivacyType = ''; // Privacy type
  String selectedTeamType = '';  // Team type

  TextEditingController _dateController = TextEditingController();
  TextEditingController _timeController = TextEditingController();

  bool isSwitched = false  ;
  bool isSwitchRef = false  ;
  bool isSwitchCam = false  ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Create Lobby'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Lobby Title text field
              Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Lobby Title',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16.5,
                      ),
                    ),
                    SizedBox(height: 8),
                    TextField(
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Friendly Practice Matches',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              // Team selection row with two columns
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Team 1',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16.5,
                          ),
                        ),
                        SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            hintText: 'Select Team 1',
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: Colors.grey.shade300),
                            ),
                            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                          ),
                          items: [
                            DropdownMenuItem(value: 'Select Team 1', child: Text('Select Team 1')),
                            DropdownMenuItem(value: 'Select Team 2', child: Text('Select Team 2')),
                          ],
                          onChanged: (String? value) {
                            print('Selected: $value');
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Team 2',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16.5,
                          ),
                        ),
                        SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            hintText: 'Select Team 2',
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: Colors.grey.shade300),
                            ),
                            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                          ),
                          items: [
                            DropdownMenuItem(value: 'Select Team 1', child: Text('Select Team 1')),
                            DropdownMenuItem(value: 'Select Team 2', child: Text('Select Team 2')),
                          ],
                          onChanged: (String? value) {
                            print('Selected: $value');
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),


              SizedBox(height: 10),
              _buildMatchTypeSection(),
              SizedBox(height: 10),
              _buildPrivacyTypeSection(),


              SizedBox(height: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Match Duration',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16.5,
                    ),
                  ),
                  SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      hintText: 'minutes',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    ),
                    items: [
                      DropdownMenuItem(value: '60 minutes', child: Text('60 minutes')),
                      DropdownMenuItem(value: '50 minutes', child: Text('50 minutes')),
                      DropdownMenuItem(value: '40 minutes', child: Text('40 minutes')),
                      DropdownMenuItem(value: '30 minutes', child: Text('30 minutes')),
                    ],
                    onChanged: (String? value) {
                      print('Selected: $value');
                    },
                  ),
                ],
              ),
              SizedBox(height: 12),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Time',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16.5,
                              ),
                              textAlign: TextAlign.start,
                            ),
                            SizedBox(height: 8),
                            Container(
                              width: double.infinity,
                              child: TextField(
                                controller: _dateController,
                                decoration: InputDecoration(
                                  hintText: 'Select Date',
                                  filled: true,
                                  fillColor: Colors.white,
                                  suffixIcon: Icon(Icons.calendar_today),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Colors.white),
                                  ),
                                ),
                                readOnly: true,
                                onTap: () {
                                  _selectDate();
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Date',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16.5,
                              ),
                              textAlign: TextAlign.start,
                            ),
                            SizedBox(height: 8),
                            Container(
                              width: double.infinity,
                              child: TextField(
                                controller: _timeController,
                                decoration: InputDecoration(
                                  hintText: 'Select Time',
                                  filled: true,
                                  fillColor: Colors.white,
                                  suffixIcon: Icon(Icons.timelapse),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Colors.white),
                                  ),
                                ),
                                readOnly: true,
                                onTap: () {
                                  _selectTime();
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Location',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16.5,
                          ),
                        ),
                        SizedBox(height: 8),
                        TextField(
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                          decoration: InputDecoration(
                            suffixIcon: Icon(Icons.location_on),
                            hintText: 'Enter Location',
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: Colors.grey.shade300),
                            ),
                            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  _buildTeamTypeSection(),

                  SizedBox(height: 10,),
                  Column(
                    children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Text('Goalkeeper', style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16.5,
                              ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Switch(value: isSwitched,
                                  onChanged: (value){
                                   setState(() {
                                     isSwitched =value;
                                   });
                                  }
                              )
                            ],
                          )
                        ],
                      ),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Text('Referee', style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16.5,
                              ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Switch(value: isSwitchRef,
                                  onChanged: (value){
                                    setState(() {
                                      isSwitchRef =value;
                                    });
                                  }
                              )
                            ],
                          )
                        ],
                      ),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Text('Camera', style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16.5,
                              ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Switch(value: isSwitchCam,
                                  onChanged: (value){
                                    setState(() {
                                      isSwitchCam =value;
                                    });
                                  }
                              )
                            ],
                          )
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 30,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: SizedBox(
                  width: double.infinity,
                  child: InkWell(
                    onTap: () {
                     Navigator.push(context,
                     MaterialPageRoute(
                         builder:(context)=>ScendCreateLobby() )
                     );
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
      ),
    );
  }

  Future<void> _selectDate() async {
    DateTime? _picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (_picked != null) {
      _dateController.text = _picked.toString().split(" ")[0];
    }
  }

  Future<void> _selectTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final String formattedTime = picked.format(context);
      _timeController.text = formattedTime;
    }
  }

  // Match type selection
  Widget _buildMatchTypeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Match Type',
          style: TextStyle(
            fontSize: 16.5,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: _buildSelectionButton(
                'Solo',
                isSelected: selectedMatchType == 'Solo',
                onTap: () => setState(() => selectedMatchType = 'Solo'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSelectionButton(
                'Team',
                isSelected: selectedMatchType == 'Team',
                onTap: () => setState(() => selectedMatchType = 'Team'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSelectionButton(
                'Scouting',
                isSelected: selectedMatchType == 'Scouting',
                onTap: () => setState(() => selectedMatchType = 'Scouting'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Privacy type selection
  Widget _buildPrivacyTypeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Privacy Type',
          style: TextStyle(
            fontSize: 16.5,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: _buildSelectionButton(
                'Public',
                isSelected: selectedPrivacyType == 'Team',
                onTap: () => setState(() => selectedPrivacyType = 'Team'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSelectionButton(
                'Private',
                isSelected: selectedPrivacyType == 'Scouting',
                onTap: () => setState(() => selectedPrivacyType = 'Scouting'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Team Size selection section
  Widget _buildTeamTypeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Team Size (Format)',
          style: TextStyle(
            fontSize: 16.5,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: _buildSelectionButton(
                '7v7',
                isSelected: selectedTeamType == '7v7',
                onTap: () => setState(() => selectedTeamType = '7v7'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSelectionButton(
                '8v8',
                isSelected: selectedTeamType == '8v8',
                onTap: () => setState(() => selectedTeamType = '8v8'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSelectionButton(
                '9v9',
                isSelected: selectedTeamType == '9v9',
                onTap: () => setState(() => selectedTeamType = '9v9'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSelectionButton(
                '10v10',
                isSelected: selectedTeamType == '10v10',
                onTap: () => setState(() => selectedTeamType = '10v10'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSelectionButton(
                '11v11',
                isSelected: selectedTeamType == '11v11',
                onTap: () => setState(() => selectedTeamType = '11v11'),
              ),
            ),
          ],
        ),

      ],
    );
  }

  // Custom button builder for selections
  Widget _buildSelectionButton(String label, {required bool isSelected, required VoidCallback onTap}) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: isSelected ? AppColors.matchtype : Colors.white, // Change color based on selection
        padding: EdgeInsets.symmetric(vertical: 16.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      onPressed: onTap,
      child: Text(
        label,
        style: TextStyle(
          color: Colors.black45,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
