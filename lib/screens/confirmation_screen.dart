import 'package:flutter/material.dart';
import '../models/car.dart';
import 'car_list_screen.dart';

class ConfirmationScreen extends StatelessWidget {
  final Car car;
  final String name;
  final String dates;
  final String location;

  const ConfirmationScreen({
    super.key,
    required this.car,
    required this.name,
    required this.dates,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Booking Confirmed')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 80),
            const SizedBox(height: 20),
            Text('Car: ${car.name}'),
            Text('Name: $name'),
            Text('Dates: $dates'),
            Text('Location: $location'),
            Text('Price: ₹${car.pricePerDay} / day'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CarListScreen(),
                    ),
                    (route) => false,
                  );
                },
                child: const Text('Book Another Car'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
