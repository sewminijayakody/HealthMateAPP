// lib/features/auth/welcome_screen.dart
import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'signup_screen.dart';
import '../../utils/constants.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/welcome_bg.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 60),
              Icon(Icons.favorite, size: 80, color: AppColors.primary),
              const SizedBox(height: 20),
              // BLACK TEXT
              Text('Welcome to HealthMate', style: AppTextStyles.title.copyWith(fontSize: 32, color: Colors.black87)),
              Text('Track. Improve. Thrive.', style: AppTextStyles.label.copyWith(color: Colors.black54)),
              const SizedBox(height: 50),

              // Tabs
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 40),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicator: const BoxDecoration(),
                  labelColor: AppColors.primary,
                  unselectedLabelColor: Colors.grey,
                  tabs: const [
                    Tab(text: 'Sign In'),
                    Tab(text: 'Sign Up'),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Expanded(
  child: TabBarView(
    controller: _tabController,
    children: const [
      LoginScreen(),
      SignupScreen(),
    ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}