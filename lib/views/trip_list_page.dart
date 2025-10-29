// lib/views/trip_list_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tripdiary/views/create_trip_page.dart';
import '../viewmodels/trip_viewmodel.dart';
import '../widgets/primary_button.dart';
import 'trip_card.dart';

class TripListPage extends StatelessWidget {
  const TripListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tripVM = Provider.of<TripViewModel>(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(24),
                ),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "บันทึกทริปการเดินทาง",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "เก็บทุกความทรงจำการเดินทางของคุณ",
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    child: PrimaryButton(
                      icon: Icons.add,
                      label: "สร้างทริปใหม่",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CreateTripPage(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: tripVM.trips.length,
                itemBuilder: (context, index) {
                  final trip = tripVM.trips[index];
                  return TripCard(trip: trip);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
