import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../controller/themecontroller.dart';

class MyProject extends StatefulWidget {
  const MyProject({super.key});

  @override
  State<MyProject> createState() => _MyProjectState();
}

class _MyProjectState extends State<MyProject> {

  Widget projectCard({
    required String lang,
    required String title,
    required List<String> points,
    required String stars,
    String? url,
    String? imagePath,
  }) {
    return Container(
      width: Get.width * 0.9,
      margin: const EdgeInsets.only(bottom: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15), // 👈 Blur effect
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1), // 👈 Semi-transparent
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.white.withOpacity(0.2), // 👈 Frosted border
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Project Image
                if (imagePath != null)
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    child: Image.asset(
                      imagePath,
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),

                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(lang,
                          style: GoogleFonts.montserrat(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.tealAccent,
                          )),
                      const SizedBox(height: 12),
                      Text(title,
                          style: GoogleFonts.poppins(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          )),
                      const SizedBox(height: 10),

                      // Bullet points
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: points
                            .map((point) => Padding(
                          padding:
                          const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text("• ",
                                  style: TextStyle(
                                      color: Colors.tealAccent,
                                      fontSize: 16)),
                              Expanded(
                                child: Text(point,
                                    style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: Colors.white70,
                                        height: 1.4)),
                              ),
                            ],
                          ),
                        ))
                            .toList(),
                      ),

                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(Icons.star,
                              color: Colors.amber, size: 18),
                          const SizedBox(width: 4),
                          Text(stars,
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 14)),
                          const Spacer(),
                          IconButton(
                            onPressed: () async {
                              if (url != null &&
                                  await canLaunchUrl(Uri.parse(url))) {
                                await launchUrl(Uri.parse(url));
                              } else {
                                Get.snackbar(
                                  'GitHub',
                                  'No URL provided for this project',
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Colors.black87,
                                  colorText: Colors.white,
                                );
                              }
                            },
                            icon: const Icon(FontAwesomeIcons.github,
                                color: Colors.white70),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xff252525),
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

        title: const Text("Projects", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(bottom: 20, top: 10),
          alignment: Alignment.center,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              projectCard(
                lang: "Flutter",
                title: "News Application",
                points: [
                  "Fetches real-time news via REST API",
                  "Category-based news filtering",
                  "Pagination & pull-to-refresh",
                ],
                stars: "10",
                url: "https://github.com/yourrepo/news_app",
                //imagePath: 'assets/images/newsApp.jpeg'
              ),
              projectCard(
                lang: "Java",
                title: "Recharge Portal",
                points: [
                  "Supports mobile & DTH recharge",
                  "Integrated secure payment gateway",
                ],
                stars: "10",
              ),
              projectCard(
                lang: "Front End",
                title: "Travel Web Pages",
                points: [
                  "Static responsive landing pages",
                  "Designed with HTML, CSS & JS",
                ],
                stars: "7",
                imagePath: 'assets/images/travleWebsite.png'
              ),
              projectCard(
                lang: "Flutter",
                title: "Weather Application",
                points: [
                  "Live weather updates using API",
                  "City-based search functionality",
                ],
                stars: "10",
              ),
              projectCard(
                lang: "Flutter",
                title: "Netflix Clone",
                points: [
                  "UI similar to Netflix mobile app",
                  "Dynamic movie list with ListView",
                ],
                stars: "10",
               // imagePath: 'assets/images/netflexClone.png'
              ),
              projectCard(
                lang: "Flutter",
                title: "My Portal",
                points: [
                  "Personal resume portfolio app",
                  "Clean UI & responsive design",
                ],
                stars: "5",
              ),
              projectCard(
                lang: "Flutter",
                title: "Bakery Application",
                points: [
                  "Manage bakery products",
                  "Delivery scheduling with API",
                ],
                stars: "10",
              //  imagePath: 'assets/images/bakeryApp.png'
              ),
              projectCard(
                lang: "Flutter",
                title: "Attendance Application",
                points: [
                  "Tracks student & teacher attendance",
                  "Integrated GET & POST APIs",
                ],
                stars: "8",
              ),
              projectCard(
                lang: "Flutter",
                title: "Question Paper Evaluator",
                points: [
                  "Multi-screen UI for evaluation system",
                  "OTP verification & secure login",
                ],
                stars: "10",
              ),
              projectCard(
                lang: "Flutter",
                title: "Seller App",
                points: [
                  "UI + API integration",
                  "Responsive seller dashboard",
                ],
                stars: "10",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
