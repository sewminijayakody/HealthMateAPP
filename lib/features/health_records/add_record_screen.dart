// lib/features/health_records/add_record_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../core/providers/health_provider.dart';
import '../../core/models/health_record.dart';
import '../../utils/constants.dart';

class AddRecordScreen extends StatefulWidget {
  final HealthRecord? record;
  const AddRecordScreen({super.key, this.record});

  @override
  State<AddRecordScreen> createState() => _AddRecordScreenState();
}

class _AddRecordScreenState extends State<AddRecordScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _stepsController;
  late TextEditingController _caloriesController;
  late TextEditingController _waterController;
  late String _date;

  @override
  void initState() {
    super.initState();
    _date = widget.record?.date ?? DateFormat('yyyy-MM-dd').format(DateTime.now());
    _stepsController = TextEditingController(text: widget.record?.steps.toString() ?? '');
    _caloriesController = TextEditingController(text: widget.record?.calories.toString() ?? '');
    _waterController = TextEditingController(text: widget.record?.water.toString() ?? '');
  }

  @override
  void dispose() {
    _stepsController.dispose();
    _caloriesController.dispose();
    _waterController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.tryParse(_date) ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _date = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final record = HealthRecord(
        id: widget.record?.id,
        date: _date,
        steps: int.parse(_stepsController.text),
        calories: int.parse(_caloriesController.text),
        water: int.parse(_waterController.text),
      );
      final provider = Provider.of<HealthProvider>(context, listen: false);
      if (widget.record == null) {
        provider.addRecord(record);
      } else {
        provider.updateRecord(record);
      }
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/add_record_bg.jpg'),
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
                      widget.record == null ? 'Add Record' : 'Edit Record',
                      style: AppTextStyles.title.copyWith(fontSize: 24),
                    ),
                  ],
                ),
              ),
              Expanded(child: _formCard()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _formCard() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Form(
        key: _formKey,
        child: ListView(
          children: [
          
            GestureDetector(
              onTap: () => _selectDate(context),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.3), width: 1.5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.calendar_today, color: AppColors.primary, size: 22),
                    const SizedBox(width: 12),
                    Text(
                      _date,
                      style: AppTextStyles.value.copyWith(fontSize: 18),
                    ),
                    const Spacer(),
                    const Icon(Icons.arrow_drop_down, color: AppColors.primary, size: 26),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),

            _field(_stepsController, 'Steps', Icons.directions_walk, AppColors.steps, '7500'),
            const SizedBox(height: 16),
            _field(_caloriesController, 'Calories Burned', Icons.local_fire_department, AppColors.calories, '350'),
            const SizedBox(height: 16),
            _field(_waterController, 'Water (ml)', Icons.water_drop, AppColors.water, '2000'),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 8,
              ),
              child: Text('Save Record', style: AppTextStyles.value.copyWith(color: Colors.white, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(TextEditingController c, String label, IconData icon, Color color, String hint) {
    return TextFormField(
      controller: c,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: color),
        filled: true,
        fillColor: color.withValues(alpha: 0.05),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: color, width: 2)),
        labelStyle: const TextStyle(color: Colors.black87),
        hintStyle: const TextStyle(color: Colors.black45),
      ),
      style: const TextStyle(color: Colors.black87),
      validator: (v) => v!.isEmpty ? 'Required' : null,
    );
  }
}