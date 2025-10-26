import 'package:flutter/material.dart';
import '../models/campus_club.dart';
import '../utils/app_colors.dart';

class ClubsScreen extends StatelessWidget {
  const ClubsScreen({super.key});

  // Mock data for campus clubs
  static final List<CampusClub> clubs = [
    CampusClub(name: 'Tech Wizards', description: 'For coding and tech enthusiasts.', icon: Icons.code, color: Colors.blue[400]!),
    CampusClub(name: 'Literary Circle', description: 'Discussing books and poetry.', icon: Icons.book, color: Colors.deepOrange[400]!),
    CampusClub(name: 'Eco Warriors', description: 'Promoting sustainability on campus.', icon: Icons.eco, color: Colors.green[400]!),
    CampusClub(name: 'Shutterbugs', description: 'The official photography club.', icon: Icons.camera_alt, color: Colors.purple[400]!),
    CampusClub(name: 'The Orators', description: 'Public speaking and debate club.', icon: Icons.record_voice_over, color: Colors.teal[400]!),
    CampusClub(name: 'Adventure Club', description: 'For hiking and outdoor activities.', icon: Icons.hiking, color: Colors.brown[400]!),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Clubs'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.0,
        ),
        itemCount: clubs.length,
        itemBuilder: (context, index) {
          return _ClubCard(club: clubs[index], index: index);
        },
      ),
    );
  }
}

// A private widget for the animated club card
class _ClubCard extends StatefulWidget {
  final CampusClub club;
  final int index;
  const _ClubCard({required this.club, required this.index});

  @override
  __ClubCardState createState() => __ClubCardState();
}

class __ClubCardState extends State<_ClubCard> {
  bool _animate = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: widget.index * 100), () {
      if(mounted) setState(() => _animate = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 400),
      opacity: _animate ? 1 : 0,
      curve: Curves.easeInOut,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        margin: EdgeInsets.only(top: _animate ? 0 : 20),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          color: widget.club.color,
          child: InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(widget.club.icon, size: 40, color: Colors.white),
                  const SizedBox(height: 8),
                  Text(
                    widget.club.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.club.description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

