// lib/features/health_records/record_list_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/health_provider.dart';
import 'add_record_screen.dart';
import '../../utils/constants.dart';

class RecordListScreen extends StatefulWidget {
  const RecordListScreen({super.key});

  @override
  State<RecordListScreen> createState() => _RecordListScreenState();
}

class _RecordListScreenState extends State<RecordListScreen> {
  String _searchDate = '';
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    // Load records when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<HealthProvider>(context, listen: false).loadRecords();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _search() async {
    final provider = Provider.of<HealthProvider>(context, listen: false);
    if (_searchDate.isEmpty) {
      await provider.loadRecords();
      provider.clearFilter();
    } else {
      final searchResults = await provider.searchByDate(_searchDate);
      provider.setFilteredRecords(searchResults);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/list_bg.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black87),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text(
                      'Health Records',
                      style: AppTextStyles.title.copyWith(fontSize: 24),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _searchBar(),
              ),
              const SizedBox(height: 16),
              Expanded(child: _recordList()),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddRecordScreen()),
        ),
      ),
    );
  }

  Widget _searchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: 'Search by date (YYYY-MM-DD)',
                prefixIcon: Icon(Icons.search, color: AppColors.primary),
                border: InputBorder.none,
                hintStyle: TextStyle(color: Colors.black45),
              ),
              style: const TextStyle(color: Colors.black87),
              onChanged: (v) {
                _searchDate = v;
                setState(() {}); // Rebuild to show/hide clear button
              },
              onSubmitted: (_) => _search(),
            ),
          ),
          // Search button
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.primary),
            onPressed: _search,
          ),
          // Clear button
          if (_searchDate.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.close, color: Colors.red),
              onPressed: () {
                _searchDate = '';
                _searchController.clear();
                _search();
                setState(() {});
              },
            ),
        ],
      ),
    );
  }

  Widget _recordList() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Consumer<HealthProvider>(
        builder: (context, provider, child) {
          final records = provider.filteredRecords;
          if (records.isEmpty) {
            return Center(
              child: Text('No records', style: AppTextStyles.label),
            );
          }
          return ListView.separated(
            // NO NUMBERS
            itemCount: records.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, i) {
              final r = records[i];
              return Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  title: Text(
                    r.date,
                    style: AppTextStyles.value.copyWith(fontSize: 16),
                  ),
                  subtitle: Wrap(
                    spacing: 10,
                    children: [
                      _iconText(
                        Icons.directions_walk,
                        '${r.steps}',
                        AppColors.steps,
                      ),
                      _iconText(
                        Icons.local_fire_department,
                        '${r.calories}',
                        AppColors.calories,
                      ),
                      _iconText(
                        Icons.water_drop,
                        '${r.water}ml',
                        AppColors.water,
                      ),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.orange),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AddRecordScreen(record: r),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => provider.deleteRecord(r.id!),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _iconText(IconData icon, String text, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 6),
        Text(
          text,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
