import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:taskmanagementapp/features/auth/screens/register_screen.dart';
import 'package:provider/provider.dart';
import 'package:taskmanagementapp/features/home/screens/home_screen.dart';
import 'package:taskmanagementapp/features/home/screens/main_navigation.dart';
import 'package:taskmanagementapp/providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final PageController controller = PageController();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool hidePassword = true;

  void nextStep() {
    controller.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void backStep() {
    controller.previousPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthProvider>();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      body: PageView(
        controller: controller,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          /// STEP 1 EMAIL
          buildEmailStep(),

          /// STEP 2 PASSWORD
          buildPasswordStep(),
        ],
      ),
    );
  }

  /// STEP 1
  Widget buildEmailStep() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// LOGO
            Hero(
              tag: "logo",
              child: SizedBox(
                height: 400,
                width: 400,
                child: Lottie.asset(
                  "assets/lottie/Man with task list.json",
                  repeat: false,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              "Chào Mừng Bạn",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            const Text(
              "Đăng nhập để quản lý công việc hàng ngày của bạn",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            /// EMAIL INPUT
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: "name@example.com",
                prefixIcon: const Icon(Icons.mail),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// CONTINUE
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: nextStep,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text("Continue"),
              ),
            ),

            const SizedBox(height: 24),

            const Row(
              children: [
                Expanded(child: Divider()),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text("OR CONTINUE WITH"),
                ),
                Expanded(child: Divider()),
              ],
            ),

            const SizedBox(height: 20),

            /// GOOGLE BUTTON ANIMATION
            TweenAnimationBuilder(
              duration: const Duration(milliseconds: 400),
              tween: Tween(begin: 0.9, end: 1.0),
              builder: (context, value, child) {
                return Transform.scale(scale: value, child: child);
              },

              child: OutlinedButton.icon(
                onPressed: () {
                  context.read<AuthProvider>().googleLogin();
                },
                icon: const Icon(Icons.g_mobiledata, size: 28),
                label: const Text("Google"),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (_, __, ___) => const RegisterScreen(),
                    transitionDuration: const Duration(milliseconds: 400),

                    transitionsBuilder: (_, animation, __, child) {
                      const begin = Offset(1, 0);
                      const end = Offset.zero;

                      final tween = Tween(
                        begin: begin,
                        end: end,
                      ).chain(CurveTween(curve: Curves.ease));

                      return SlideTransition(
                        position: animation.drive(tween),
                        child: FadeTransition(opacity: animation, child: child),
                      );
                    },
                  ),
                );
              },

              child: const Text.rich(
                TextSpan(
                  text: "Don't have an account? ",
                  children: [
                    TextSpan(
                      text: "Sign Up",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// STEP 2
  Widget buildPasswordStep() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),

        child: Column(
          children: [
            /// BACK BUTTON
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: backStep,
                icon: const Icon(Icons.arrow_back),
                label: const Text("Back"),
              ),
            ),

            const Spacer(),

            /// LOGO
            Hero(
              tag: "logo",
              child: Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 34),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              "Verify it's you",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            /// PASSWORD INPUT
            TextField(
              controller: passwordController,
              obscureText: hidePassword,
              decoration: InputDecoration(
                hintText: "Enter your password",
                prefixIcon: const Icon(Icons.lock),
                suffixIcon: IconButton(
                  icon: Icon(
                    hidePassword ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      hidePassword = !hidePassword;
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// LOGIN BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final auth = context.read<AuthProvider>();
                  auth.login(
                    emailController.text.trim(),
                    passwordController.text.trim(),
                  );
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const MainNavigation()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text("Log In"),
              ),
            ),

            const SizedBox(height: 20),

            const Text.rich(
              TextSpan(
                text: "Not your account? ",
                children: [
                  TextSpan(
                    text: "Switch Account",
                    style: TextStyle(color: Colors.blue),
                  ),
                ],
              ),
            ),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}
