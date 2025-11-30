// lib/features/dashboard/dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/health_provider.dart';
import '../../core/models/health_record.dart';
import '../health_records/add_record_screen.dart';
import '../health_records/record_list_screen.dart';
import '../profile/profile_screen.dart'; 
import '../../utils/constants.dart';
import '../../core/providers/auth_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final healthProvider = Provider.of<HealthProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final summary = healthProvider.todaySummary;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/dashboard_bg.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('HealthMate', style: AppTextStyles.title),
                        Text('Hello, ${authProvider.user?.name.split(' ').first ?? 'User'}!', style: AppTextStyles.label),
                      ],
                    ),
                    
                    GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
                      child: CircleAvatar(
                        radius: 26,
                        backgroundColor: Colors.white.withValues(alpha: 0.9),
                        child: Icon(Icons.person, color: AppColors.primary, size: 30),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                // TODAY'S SUMMARY
                Expanded(
                  child: summary != null ? _buildSummaryCard(summary) : _buildEmptyCard(),
                ),

                const SizedBox(height: 20),

                // ACTION BUTTONS
                Row(
                  children: [
                    Expanded(
                      child: _actionButton(
                        'Add Record',
                        Icons.add_circle,
                        AppColors.primary,
                        () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddRecordScreen())),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _actionButton(
                        'View History',
                        Icons.list_alt,
                        AppColors.accent,
                        () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RecordListScreen())),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // TODAY'S SUMMARY CARD
  Widget _buildSummaryCard(HealthRecord summary) {
    return _card([
      Text('Today\'s Summary', style: AppTextStyles.title.copyWith(fontSize: 22)),
      const SizedBox(height: 30),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _metric(Icons.directions_walk, '${summary.steps}', 'steps', AppColors.steps),
          _metric(Icons.local_fire_department, '${summary.calories}', 'kcal', AppColors.calories),
          _metric(Icons.water_drop, '${summary.water}', 'ml', AppColors.water),
        ],
      ),
    ]);
  }

  // EMPTY STATE
  Widget _buildEmptyCard() {
    return _card([
      Icon(Icons.monitor_heart, size: 70, color: AppColors.primary),
      const SizedBox(height: 20),
      Text('No Data Yet', style: AppTextStyles.title.copyWith(fontSize: 22)),
      Text('Start tracking your health!', style: AppTextStyles.label),
    ]);
  }

  // GLASS CARD
  Widget _card(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: children),
    );
  }

  // METRIC WIDGET
  Widget _metric(IconData icon, String value, String unit, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 2),
          ),
          child: Icon(icon, size: 36, color: color),
        ),
        const SizedBox(height: 12),
        Text(value, style: AppTextStyles.value.copyWith(fontSize: 22)),
        Text(unit, style: AppTextStyles.label.copyWith(fontSize: 13)),
      ],
    );
  }

  // ACTION BUTTON
  Widget _actionButton(String label, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: color.withValues(alpha: 0.4), blurRadius: 12, offset: const Offset(0, 6))],
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}