import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:top_top/config/app_colors.dart';
import 'package:top_top/config/imagesUrl.dart';

class ScendCreateLobby extends StatefulWidget {
  const ScendCreateLobby({super.key});

  @override
  _ScendCreateLobbyState createState() => _ScendCreateLobbyState();
}

class _ScendCreateLobbyState extends State<ScendCreateLobby> {
  String selectedMatchType = '';  // Match type
  String selectedPrivacyType = '';
  String selectedTeamType = '';

  TextEditingController _dateController = TextEditingController();
  TextEditingController _timeController = TextEditingController();

  // Success Dialog Method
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
                  'Lobby Create!',
                  style: GoogleFonts.barlow(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 12),

                // Success Message
                Text(
                  'Your match lobby is ready. Share it with others to join',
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
                      'Share on Whatsapp',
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Create Lobby'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Lobby Title Section
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Lobby Title', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.5)),
                  SizedBox(height: 8),
                  TextField(
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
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
              SizedBox(height: 16),

              // Team 1 Dropdown
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Team 1', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.5)),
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
              SizedBox(height: 10),

              // Match Type, Privacy Type, and Team Type Sections
              _buildMatchTypeSection(),
              SizedBox(height: 10),
              _buildPrivacyTypeSection(),
              SizedBox(height: 10),
              _buildTeamTypeSection(),

              // Maximum Slots
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Maximum Slots', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.5)),
                  SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      hintText: '',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    ),
                    items: [
                      DropdownMenuItem(value: '60 ', child: Text('60 ')),
                      DropdownMenuItem(value: '50 ', child: Text('50 ')),
                      DropdownMenuItem(value: '40 ', child: Text('40 ')),
                      DropdownMenuItem(value: '30 ', child: Text('30 ')),
                    ],
                    onChanged: (String? value) {
                      print('Selected: $value');
                    },
                  ),
                ],
              ),
              SizedBox(height: 10),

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

              // Location Section
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Location', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.5)),
                  SizedBox(height: 8),
                  TextField(
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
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
              SizedBox(height: 10),

              // Price Selection
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Price', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.5)),
                  SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      hintText: '',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    ),
                    items: [
                      DropdownMenuItem(value: '\$60 ', child: Text('\$60 ')),
                      DropdownMenuItem(value: '\$50 ', child: Text('\$50 ')),
                      DropdownMenuItem(value: '\$40 ', child: Text('\$40 ')),
                    ],
                    onChanged: (String? value) {
                      print('Selected: $value');
                    },
                  ),
                ],
              ),

              // Create Lobby Button
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: SizedBox(
                  width: double.infinity,
                  child: InkWell(
                    onTap: () {
                      // Show success dialog
                      _showSuccessDialog();
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      decoration: BoxDecoration(
                        color: AppColors.cont_three_iconColor,
                        borderRadius: BorderRadius.circular(8),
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
              ),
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
        const SizedBox(height: 8),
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
                'U18',
                isSelected: selectedTeamType == 'U18',
                onTap: () => setState(() => selectedTeamType = 'U18'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSelectionButton(
                'U21',
                isSelected: selectedTeamType == 'U21',
                onTap: () => setState(() => selectedTeamType = 'U21'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSelectionButton(
                'U23',
                isSelected: selectedTeamType == 'U23',
                onTap: () => setState(() => selectedTeamType = 'U23'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSelectionButton(String title, {required bool isSelected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.green : Colors.grey.shade400,
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}