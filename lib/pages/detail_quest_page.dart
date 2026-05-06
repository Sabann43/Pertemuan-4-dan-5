import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/quest_model.dart';

class DetailQuestPage extends StatefulWidget {
  final Quest quest;

  const DetailQuestPage({super.key, required this.quest});

  @override
  State<DetailQuestPage> createState() => _DetailQuestPageState();
}

class _DetailQuestPageState extends State<DetailQuestPage> {
  void _takeQuest() {
    if (!widget.quest.completed) {
      setState(() {
        widget.quest.completed = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'MISSION_ACCEPTED: CORE_UPDATED',
            style: GoogleFonts.shareTechMono(color: Colors.white),
          ),
          backgroundColor: const Color(0xFF00F5FF),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      appBar: AppBar(
        title: Text(
          'MISSION_DATA_CORE',
          style: GoogleFonts.orbitron(fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 2),
        ),
        backgroundColor: const Color(0xFF151921),
        elevation: 0,
        foregroundColor: const Color(0xFF00F5FF),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 300,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(widget.quest.image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(
                  height: 300,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        const Color(0xFF0B0E14).withOpacity(0.5),
                        const Color(0xFF0B0E14),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _getRankColor(widget.quest.rank),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          "RANK_${widget.quest.rank}",
                          style: GoogleFonts.orbitron(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        widget.quest.title.toUpperCase(),
                        style: GoogleFonts.russoOne(
                          fontSize: 28,
                          color: Colors.white,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCyberInfo(Icons.token, "REWARD_ALLOCATION", widget.quest.reward, const Color(0xFF00F5FF)),
                  const SizedBox(height: 30),
                  Text(
                    'MISSION_BRIEFING',
                    style: GoogleFonts.orbitron(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFFF007F),
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF151921),
                      border: Border(left: BorderSide(color: const Color(0xFFFF007F), width: 2)),
                    ),
                    child: Text(
                      widget.quest.desc,
                      style: GoogleFonts.shareTechMono(
                        fontSize: 14,
                        color: Colors.white70,
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),
                  InkWell(
                    onTap: widget.quest.completed ? null : _takeQuest,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      decoration: BoxDecoration(
                        color: widget.quest.completed ? Colors.grey[900] : const Color(0xFFFF007F).withOpacity(0.1),
                        border: Border.all(color: widget.quest.completed ? Colors.grey : const Color(0xFFFF007F)),
                        boxShadow: widget.quest.completed ? [] : [
                          BoxShadow(color: const Color(0xFFFF007F).withOpacity(0.2), blurRadius: 15),
                        ],
                      ),
                      child: Text(
                        widget.quest.completed ? 'MISSION_LOCKED' : 'INITIALIZE_MISSION',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.orbitron(
                          color: widget.quest.completed ? Colors.grey : const Color(0xFFFF007F),
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCyberInfo(IconData icon, String label, String value, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: GoogleFonts.shareTechMono(color: Colors.white30, fontSize: 10),
            ),
            Text(
              value.toUpperCase(),
              style: GoogleFonts.orbitron(
                color: color,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Color _getRankColor(String rank) {
    switch (rank.toUpperCase()) {
      case 'S': return const Color(0xFFFF007F);
      case 'A': return const Color(0xFF00F5FF);
      case 'B': return const Color(0xFF7000FF);
      case 'C': return const Color(0xFF39FF14);
      default: return Colors.white54;
    }
  }
}


