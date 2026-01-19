import 'package:flutter/material.dart';
import '../models/car.dart';
import 'confirmation_screen.dart';

class BookingScreen extends StatelessWidget {
  final Car car;

  BookingScreen({super.key, required this.car});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Booking Details')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Your Name'),
            ),
            TextField(
              controller: dateController,
              decoration: const InputDecoration(labelText: 'Rental Dates'),
            ),
            TextField(
              controller: locationController,
              decoration: const InputDecoration(labelText: 'Pickup Location'),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ConfirmationScreen(
                        car: car,
                        name: nameController.text,
                        dates: dateController.text,
                        location: locationController.text,
                      ),
                    ),
                  );
                },
                child: const Text('Confirm Booking'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
