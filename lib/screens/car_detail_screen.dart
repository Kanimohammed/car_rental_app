import 'package:flutter/material.dart';
import '../models/car.dart';
import 'booking_screen.dart';

class CarDetailScreen extends StatelessWidget {
  final Car car;

  const CarDetailScreen({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(car.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(car.image, height: 180),
            const SizedBox(height: 10),
            Text('Price: ₹${car.pricePerDay} / day',
                style: const TextStyle(fontSize: 18)),
            Text('Fuel: ${car.fuelType}'),
            Text('Seats: ${car.seats}'),
            Text(
              car.available ? 'Available' : 'Not Available',
              style: TextStyle(
                color: car.available ? Colors.green : Colors.red,
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: car.available
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BookingScreen(car: car),
                          ),
                        );
                      }
                    : null,
                child: const Text('Book Now'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
