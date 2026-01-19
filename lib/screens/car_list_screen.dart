import 'package:flutter/material.dart';
import '../data/mock_cars.dart';
import '../models/car.dart';
import 'car_detail_screen.dart';

class CarListScreen extends StatelessWidget {
  const CarListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Available Cars')),
      body: ListView.builder(
        itemCount: mockCars.length,
        itemBuilder: (context, index) {
          Car car = mockCars[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Image.network(car.image),
              title: Text(car.name),
              subtitle: Text('₹${car.pricePerDay} / day'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CarDetailScreen(car: car),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
