import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmanagementapp/features/auth/screens/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController controller = PageController();
  int index = 0;

  late AnimationController floatingController;

  @override
  void initState() {
    super.initState();

    floatingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);
  }

  Future completeOnboarding() async {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const LoginScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  void nextPage() {
    if (index < 2) {
      controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      completeOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff3B82F6), Color(0xff1E3A8A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Stack(
            children: [
              PageView(
                controller: controller,
                onPageChanged: (i) {
                  setState(() {
                    index = i;
                  });
                },
                children: [
                  buildPage(
                    lottie: "assets/lottie/STUDENT.json",
                    title: "Bắt đầu một cách dễ dàng",
                    desc:
                        "Quản lý công việc và tài chính của bạn với hệ thống đơn giản và an toàn của chúng tôi.",
                  ),

                  buildPage(
                    lottie: "assets/lottie/CheckMark.json",
                    title: "Stay Organized",
                    desc:
                        "Phân loại các nhiệm vụ và dự án của bạn để dễ dàng quản lý mọi thứ.",
                  ),

                  buildPage(
                    lottie: "assets/lottie/Get thingsdone.json",
                    title: "Theo dõi tiến độ của bạn",
                    desc:
                        "Trực quan hóa năng suất với các số liệu thống kê và thông tin chi tiết hữu ích.",
                  ),
                ],
              ),

              Positioned(
                top: 10,
                right: 20,
                child: TextButton(
                  onPressed: completeOnboarding,
                  child: const Text(
                    "Skip",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              Positioned(
                bottom: 120,
                left: 0,
                right: 0,
                child: Center(
                  child: SmoothPageIndicator(
                    controller: controller,
                    count: 3,
                    effect: const WormEffect(
                      dotHeight: 10,
                      dotWidth: 10,
                      activeDotColor: Colors.white,
                      dotColor: Colors.white38,
                    ),
                  ),
                ),
              ),

              Positioned(
                bottom: 40,
                left: 24,
                right: 24,
                child: ElevatedButton(
                  onPressed: nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(
                    index == 2 ? "Get Started →" : "Continue",
                    style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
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

  Widget buildPage({
    required String lottie,
    required String title,
    required String desc,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: floatingController,
            builder: (_, child) {
              double offset = sin(floatingController.value * pi * 2) * 10;

              return Transform.translate(
                offset: Offset(0, offset),
                child: child,
              );
            },

            child: glassCard(child: Lottie.asset(lottie, height: 200)),
          ),

          const SizedBox(height: 60),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          Text(
            desc,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget glassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),

      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),

        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),

          child: child,
        ),
      ),
    );
  }
}
