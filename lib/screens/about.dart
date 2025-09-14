import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../controller/themecontroller.dart';

class MyAbout extends StatefulWidget {
  const MyAbout({super.key});

  @override
  State<MyAbout> createState() => _MyAboutState();
}

class _MyAboutState extends State<MyAbout> {
  // Helper function to launch URL
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not launch $url');
    }
  }

  Widget _buildTimelineItem({
    required String year,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Dot + line
        Column(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: const BoxDecoration(
                color: Colors.teal,
                shape: BoxShape.circle,
              ),
            ),
            Container(
              width: 2,
              height: 60,
              color: Colors.teal,
            ),
          ],
        ),
        const SizedBox(width: 12),
        // Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(year,
                  style: const TextStyle(
                      color: Colors.grey, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(title,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold)),
              Text(subtitle,
                  style: const TextStyle(color: Colors.white70, fontSize: 14)),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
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
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile section
            Container(
              width: double.infinity,
              height: Get.height * 0.45,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal, Colors.black],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 70,
                    backgroundImage: AssetImage("assets/images/profile.jpg"),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Apurva Bansode",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Flutter Developer",
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      // Option 1: WhatsApp chat
                      _launchURL("https://wa.me/919146763317?text=Hi Apurva, I’d like to connect with you!");

                      // Option 2: Email (uncomment if you want email instead of WhatsApp)
                      // final Uri emailUri = Uri(
                      //   scheme: 'mailto',
                      //   path: 'apurva@example.com', // Replace with your email
                      //   query: 'subject=Job Opportunity&body=Hi Apurva, I’d like to connect with you!',
                      // );
                      // launchUrl(emailUri);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                    ),
                    child: const Text("Hire Me"),
                  )

                ],
              ),
            ),

            // Social Icons
           // const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    _launchURL("https://www.linkedin.com/in/apurva-bansode-07279b215/");
                  },
                  icon: const Icon(FontAwesomeIcons.linkedinIn,
                      color: Colors.white, size: 28),
                ),
                IconButton(
                  onPressed: () {
                    _launchURL("https://github.com/ApurvaBansode1102");
                  },
                  icon: const Icon(FontAwesomeIcons.github,
                      color: Colors.white, size: 28),
                ),
                IconButton(
                  onPressed: () {
                    _launchURL("https://wa.me/9146763317");
                  },
                  icon: const Icon(FontAwesomeIcons.whatsapp,
                      color: Colors.white, size: 28),
                ),
                IconButton(
                  onPressed: () {
                    _launchURL("https://www.instagram.com/itsme__apurvaa55");
                  },
                  icon: const Icon(FontAwesomeIcons.instagram,
                      color: Colors.white, size: 28),
                ),
              ],
            ),

            // Timeline Section
            const SizedBox(height: 30),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Education & Experience",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  _buildTimelineItem(
                    year: "2018 - 2021",
                    title: "B.Sc. Computer Science",
                    subtitle: "SPPU University, Pune",
                  ),
                  _buildTimelineItem(
                    year: "2021 - 2023",
                    title: "M.Sc. Computer Science",
                    subtitle: "SPPU University, Pune",
                  ),
                  _buildTimelineItem(
                    year: "2024 - 2025",
                    title: "Flutter Developer Intern",
                    subtitle: "Tekhnologia Pvt. Ltd, Pune",
                  ),
                  _buildTimelineItem(
                    year: "Jan 2025 to May 205",
                    title: "Flutter Developer",
                    subtitle: "Pentagon Pvt. Ltd, Andheri Mumbai",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
