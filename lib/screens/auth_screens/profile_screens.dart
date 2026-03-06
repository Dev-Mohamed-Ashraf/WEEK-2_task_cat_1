import 'package:flutter/material.dart';
import 'package:week_tow/screens/auth_screens/widget/edite_profile.dart';
import 'package:week_tow/screens/widget/app_text.dart';
import 'package:week_tow/theme/app_colors.dart';
import 'package:week_tow/services/auth_service.dart';
import 'package:week_tow/screens/auth_screens/login.dart';

class ProfileScreens extends StatefulWidget {
  const ProfileScreens({super.key});

  @override
  State<ProfileScreens> createState() => _ProfileScreensState();
}

class _ProfileScreensState extends State<ProfileScreens> {
  Map<String, dynamic>? userData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    final data = await AuthService().fetchUserData();
    setState(() {
      userData = data;
      isLoading = false;
    });
  }

  void _logOut() async {
    await AuthService().logOut();
    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const Login()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final String name = userData?['name'] ?? "Unknown User";
    final String email = userData?['email'] ?? "Unknown Email";
    final String phone = userData?['phone'] ?? "Unknown Phone";

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 100),
            CircleAvatar(
              radius: 80,
              child: ClipOval(
                child: Image.asset("assets/logo1.png", color: AppColors.red),
              ),
            ),
            SizedBox(height: 30),
            EditeProfile(gmail: name, icons: Icon(Icons.edit)),
            EditeProfile(gmail: email, icons: Icon(Icons.mail)),
            EditeProfile(gmail: phone, icons: Icon(Icons.phone)),
            SizedBox(height: 40),
            GestureDetector(
              onTap: _logOut,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.red,
                  borderRadius: BorderRadius.circular(5),
                ),
                width: double.infinity,
                height: 60,
                child: Center(
                  child: AppText(
                    text: "Log out",
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    size: 30,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
