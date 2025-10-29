// lib/views/create_trip_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/trip.dart';
import '../viewmodels/trip_viewmodel.dart';
import '../widgets/privacy_option_tile.dart';

class CreateTripPage extends StatefulWidget {
  const CreateTripPage({super.key});

  @override
  State<CreateTripPage> createState() => _CreateTripPageState();
}

class _CreateTripPageState extends State<CreateTripPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  DateTime? _startDate;
  DateTime? _endDate;
  String _privacy = 'private';

  Future<void> _pickDate(BuildContext context, bool isStart) async {
    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (selected != null) {
      setState(() {
        if (isStart) {
          _startDate = selected;
        } else {
          _endDate = selected;
        }
      });
    }
  }

  void _createTrip() {
    if (_formKey.currentState!.validate()) {
      final vm = Provider.of<TripViewModel>(context, listen: false);

      // ...existing code...
      final trip = Trip(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text,
        description: _descController.text,
        dateRange:
            "${_formatDate(_startDate)} - ${_formatDate(_endDate)}",
        locationInfo: "0 สถานที่",
        days: _endDate != null && _startDate != null
            ? _endDate!.difference(_startDate!).inDays + 1
            : 1,
        placesCount: 0, // added required parameter
        imageUrl:
            'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
        privacy: _privacy,
      );
// ...existing code...

      vm.addTrip(trip);
      Navigator.pop(context);
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return "dd/mm/yyyy";
    return "${date.day}/${date.month}/${date.year + 543}";
    // เพิ่มปีแบบพ.ศ.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("สร้างทริปใหม่"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("ชื่อทริป *"),
              const SizedBox(height: 6),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  hintText: "เช่น ทริปเหนือ 2025",
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v == null || v.isEmpty ? "กรุณากรอกชื่อทริป" : null,
              ),
              const SizedBox(height: 16),

              const Text("รายละเอียด"),
              const SizedBox(height: 6),
              TextFormField(
                controller: _descController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: "บอกเล่าเกี่ยวกับทริปนี้...",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("วันเริ่มต้น *"),
                        const SizedBox(height: 6),
                        InkWell(
                          onTap: () => _pickDate(context, true),
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              suffixIcon: Icon(Icons.calendar_today),
                            ),
                            child: Text(_formatDate(_startDate)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("วันสิ้นสุด *"),
                        const SizedBox(height: 6),
                        InkWell(
                          onTap: () => _pickDate(context, false),
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              suffixIcon: Icon(Icons.calendar_today),
                            ),
                            child: Text(_formatDate(_endDate)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              const Text("ความเป็นส่วนตัว"),
              const SizedBox(height: 10),

              PrivacyOptionTile(
                value: "private",
                groupValue: _privacy,
                title: "ส่วนตัว",
                subtitle: "เห็นได้เฉพาะคุณ",
                icon: Icons.lock,
                onChanged: (v) => setState(() => _privacy = v!),
              ),
              PrivacyOptionTile(
                value: "friend",
                groupValue: _privacy,
                title: "เพื่อน",
                subtitle: "แชร์ให้เพื่อนดูได้",
                icon: Icons.group,
                onChanged: (v) => setState(() => _privacy = v!),
              ),
              PrivacyOptionTile(
                value: "public",
                groupValue: _privacy,
                title: "สาธารณะ",
                subtitle: "ทุกคนสามารถดูได้",
                icon: Icons.public,
                onChanged: (v) => setState(() => _privacy = v!),
              ),

              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: _createTrip,
                  child: const Text("สร้างทริป"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
