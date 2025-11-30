import 'package:flutter/material.dart';
import 'package:health_mate/core/database/database_helper.dart';
import 'package:health_mate/core/models/health_record.dart';

class HealthProvider with ChangeNotifier {
  final DatabaseHelper _db = DatabaseHelper();
  List<HealthRecord> _records = [];
  List<HealthRecord> _filteredRecords = [];
  HealthRecord? _todaySummary;

  List<HealthRecord> get records => _records;
  List<HealthRecord> get filteredRecords =>
      _filteredRecords.isNotEmpty ? _filteredRecords : _records;
  HealthRecord? get todaySummary => _todaySummary;

  Future<void> loadRecords() async {
    _records = await _db.getAll();
    _filteredRecords = [];
    notifyListeners();
  }

  void setFilteredRecords(List<HealthRecord> records) {
    _filteredRecords = records;
    notifyListeners();
  }

  void clearFilter() {
    _filteredRecords = [];
    notifyListeners();
  }

  Future<void> loadTodaySummary() async {
    _todaySummary = await _db.getTodaySummary();
    notifyListeners();
  }

  Future<void> addRecord(HealthRecord record) async {
    await _db.insert(record);
    await loadRecords();
    await loadTodaySummary();
  }

  Future<void> updateRecord(HealthRecord record) async {
    await _db.update(record);
    await loadRecords();
    await loadTodaySummary();
  }

  Future<void> deleteRecord(int id) async {
    await _db.delete(id);
    await loadRecords();
    await loadTodaySummary();
  }

  Future<List<HealthRecord>> searchByDate(String date) async {
    return await _db.getByDate(date);
  }
}
