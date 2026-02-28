import 'package:flutter/material.dart';

void main() => runApp(const GaliPartnerApp());

class GaliPartnerApp extends StatelessWidget {
  const GaliPartnerApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        primaryColor: const Color(0xFF0052FF),
      ),
      home: const FounderHeroScreen(),
    );
  }
}

// --- SCREEN 1: THE EXECUTIVE HERO SCREEN ---
class FounderHeroScreen extends StatelessWidget {
  const FounderHeroScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 1, 13, 37),
      body: Stack(
        children: [
          Positioned(
            top: -60,
            right: -60,
            child: CircleAvatar(
              radius: 140,
              backgroundColor: Colors.white.withOpacity(0.08),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 30),
                const Text(
                  "GALI PARTNER GLOBAL",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 5,
                    fontSize: 12,
                  ),
                ),
                const Spacer(),

                // FOUNDER AVATAR WITH NEON DEPTH
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.cyanAccent.withOpacity(0.4),
                        blurRadius: 60,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const CircleAvatar(
                    radius: 110,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 106,
                      backgroundImage: AssetImage('assets/images/founder.jpeg'),
                    ),
                  ),
                ),

                const SizedBox(height: 40),
                const Text(
                  "CHIEF VISIONARY OFFICER",
                  style: TextStyle(
                    color: Color.fromARGB(255, 10, 239, 255),
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Rajni Bavan",
                  style: TextStyle(
                    fontSize: 52,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: -1,
                  ),
                ),
                const Spacer(),

                // CALL TO ACTION BUTTON
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 40,
                  ),
                  child: InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfessionalAboutPage(),
                      ),
                    ),
                    child: Container(
                      height: 75,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 30,
                            offset: const Offset(0, 15),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          "EXPLORE THE VISION",
                          style: TextStyle(
                            color: Color.fromARGB(255, 0, 94, 255),
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- SCREEN 2: THE FOUNDER'S BIOGRAPHY (PROFESSIONAL ENGLISH) ---
class ProfessionalAboutPage extends StatelessWidget {
  const ProfessionalAboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.black),
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        elevation: 0,
        title: const Text(
          "EXECUTIVE PROFILE",
          style: TextStyle(
            color: Color.fromARGB(255, 87, 87, 87),
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CATCHY TITLE
            const Text(
              "About the Visionary",
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w900,
                color: Color.fromARGB(255, 0, 64, 255),
                height: 1.1,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 35),

            // IMAGE WITH PREMIUM SHADOW & BORDER
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(35),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0052FF).withOpacity(0.15),
                    blurRadius: 40,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(35),
                child: Image.asset(
                  'assets/images/founder.jpeg',
                  height: 380,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 40),

            // NAME WITH TAG
            Row(
              children: [
                const Text(
                  "Rajni Bavan",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0052FF).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    "FOUNDER",
                    style: TextStyle(
                      color: Color(0xFF0052FF),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // HIGHLIGHTED CONTENT (Using RichText for impact)
            RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 17,
                  color: Colors.black87,
                  height: 1.8,
                  fontFamily: 'Roboto', // Ya aapka default font
                ),
                children: [
                  const TextSpan(text: "As a distinguished "),
                  TextSpan(
                    text: "MCA professional",
                    style: TextStyle(
                      color: const Color(0xFF0052FF),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const TextSpan(text: ", Rajni Bavan is spearheading a "),
                  TextSpan(
                    text: "digital revolution",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const TextSpan(
                    text:
                        " in India's hyperlocal landscape. Her mission through 'Gali Partner' is to democratize technology for the unorganized sector.\n\n",
                  ),
                  const TextSpan(text: "She is dedicated to building a "),
                  TextSpan(
                    text: "Trillion-Dollar ecosystem",
                    style: TextStyle(
                      color: const Color(0xFF0052FF),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const TextSpan(
                    text: " that fosters financial inclusion, dignity, and ",
                  ),
                  TextSpan(
                    text: "sustainable growth",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const TextSpan(text: " for the backbone of India's economy."),
                ],
              ),
            ),

            const SizedBox(height: 45),

            // STRATEGIC MILESTONES (Refined Cards)
            _buildExecutiveCard(
              Icons.school_rounded,
              "Academic Excellence",
              "Master of Computer Applications (MCA)",
            ),
            _buildExecutiveCard(
              Icons.insights_rounded,
              "Strategic Vision",
              "Trillion Dollar Economic Impact",
            ),
            _buildExecutiveCard(
              Icons.public_rounded,
              "Core Mission",
              "Digital Life for 1 Million+ Vendors",
            ),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildExecutiveCard(IconData icon, String title, String desc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFF),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF0052FF).withOpacity(0.08)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0052FF).withOpacity(0.05),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Icon(icon, color: const Color(0xFF0052FF), size: 28),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
