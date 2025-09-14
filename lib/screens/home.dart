import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:savi/controller/downloadcontroller.dart';
import '../controller/themecontroller.dart';
import 'about.dart';
import 'project.dart';

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {
  final DownloadController downloadController = Get.put(DownloadController());

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildAchievement(String number, String label) {
    return Column(
      children: [
        Text(number,
            style: const TextStyle(
                fontSize: 26, fontWeight: FontWeight.bold, color: Colors.teal)),
        Text(label, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }

  Widget _buildSpec(IconData icon, String tech) {
    return Card(
      color: Colors.black,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.teal, size: 28),
            const SizedBox(height: 8),
            Text(tech, style: const TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F2027),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF0F2027),
        actions: [
          IconButton(
            icon: Icon(Get.find<ThemeController>().isDarkMode.value
                ? Icons.light_mode
                : Icons.dark_mode),
            onPressed: () {
              Get.find<ThemeController>().toggleTheme();
            },
          ),
        ],

        leading: PopupMenuButton(
          color: Colors.black,
          icon: const Icon(Icons.menu, color: Colors.white),

          itemBuilder: (context) => [
            PopupMenuItem(
              child: TextButton(
                onPressed: () => Get.to(() => const MyProject()),
                child: const Text("Projects", style: TextStyle(color: Colors.white)),
              ),
            ),
            PopupMenuItem(
              child: TextButton(
                onPressed: () => Get.to(() => const MyAbout()),
                child: const Text("About Me", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Roles
            AnimatedTextKit(
              repeatForever: true,
              animatedTexts: [
                TyperAnimatedText("Flutter Developer",
                    textStyle: GoogleFonts.poppins(fontSize: 18, color: Colors.white)),
                TyperAnimatedText("Mobile App Enthusiast",
                    textStyle: GoogleFonts.poppins(fontSize: 18, color: Colors.white)),
                TyperAnimatedText("UI/UX Learner",
                    textStyle: GoogleFonts.poppins(fontSize: 18, color: Colors.white)),
              ],
            ),
            const SizedBox(height: 30),

            // Resume
            Obx(() {
              if (downloadController.isDownloading.value) {
                return Column(
                  children: [
                    const Text("Downloading...", style: TextStyle(color: Colors.white)),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: downloadController.downloadProgress.value,
                      backgroundColor: Colors.white24,
                      color: Colors.tealAccent,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ],
                );
              } else {
                return ElevatedButton.icon(
                  onPressed: () => downloadController.resumeDownload(),
                  icon: const Icon(Icons.download),
                  label: const Text("Download Resume"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                );
              }
            }),
            const SizedBox(height: 30),

            // Skills
            _buildSectionTitle("Skills"),
            const SkillChip(skill: "Flutter", level: 0.9),
            const SkillChip(skill: "Dart", level: 0.85),
            const SkillChip(skill: "REST API", level: 0.75),
         //   const SkillChip(skill: "Firebase", level: 0.7),

            // Achievements
            _buildSectionTitle("Achievements"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildAchievement("8+", "Flutter Projects"),
                _buildAchievement("1", "Java Project"),
                _buildAchievement("1", "Python Project"),
              ],
            ),

            // Specialization
            _buildSectionTitle("Specialized In"),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildSpec(Icons.flutter_dash, "Flutter"),
                _buildSpec(FontAwesomeIcons.database, "Firebase"),
                _buildSpec(Icons.code, "Dart"),
                _buildSpec(FontAwesomeIcons.html5, "HTML5"),
                _buildSpec(FontAwesomeIcons.css3, "CSS"),
                _buildSpec(FontAwesomeIcons.github, "Git"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SkillChip extends StatelessWidget {
  final String skill;
  final double level;
  const SkillChip({super.key, required this.skill, required this.level});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(skill,
              style: GoogleFonts.poppins(fontSize: 16, color: Colors.white)),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: level,
            backgroundColor: Colors.white24,
            color: Colors.tealAccent,
            minHeight: 7,
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }
}
