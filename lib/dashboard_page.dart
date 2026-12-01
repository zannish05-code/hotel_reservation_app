
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  DateTime? checkInDate;
  DateTime? checkOutDate;

  // Date Picker
  Future<void> selectDate(bool isCheckIn) async {
    final DateTime today = DateUtils.dateOnly(DateTime.now());

    final DateTime firstDate = isCheckIn
        ? today
        : (checkInDate ?? today).add(const Duration(days: 1));

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isCheckIn
          ? checkInDate ?? firstDate
          : checkOutDate ?? firstDate,
      firstDate: firstDate,
      lastDate: today.add(const Duration(days: 366)),
    );

    if (picked != null && mounted) {
      setState(() {
        if (isCheckIn) {
          checkInDate = picked;

          if (checkOutDate != null &&
              !checkOutDate!.isAfter(picked)) {
            checkOutDate = null;
          }
        } else {
          checkOutDate = picked;
        }
      });
    }
  }

  // Format Date
  String formatDate(DateTime? date) {
    if (date == null) {
      return 'Select Date';
    }

    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: const Color(0xFF173D35),
        foregroundColor: Colors.white,
        title: const Text('LUMÉ HOTEL'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(
                context,
                '/login',
              );
            },
          ),
        ],
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [

            const Text(
              'Welcome, Guest!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF173D35),
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Find your perfect escape.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 22),

            // Hotel Banner
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.network(
                'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=1000',
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 220,
                    color: const Color(0xFF173D35),
                    child: const Icon(
                      Icons.hotel,
                      size: 80,
                      color: Colors.white,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 18),

            const Text(
              'Lumé Luxury Resort',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF173D35),
              ),
            ),

            const SizedBox(height: 8),

            const Row(
              children: [
                Icon(
                  Icons.location_on,
                  color: Color(0xFF173D35),
                  size: 18,
                ),
                SizedBox(width: 5),
                Text('Kuching, Sarawak'),
              ],
            ),

            const SizedBox(height: 10),

            const Row(
              children: [
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star_half, color: Colors.amber),
                SizedBox(width: 8),
                Text('4.8 (320 reviews)'),
              ],
            ),

            const SizedBox(height: 15),

            const Text(
              'Experience comfort and elegance in the heart '
                  'of Kuching. Relax in our luxurious rooms '
                  'and enjoy premium hotel facilities.',
              style: TextStyle(
                fontSize: 14,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 25),

            // Hotel Facilities
            const Text(
              'Hotel Facilities',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF173D35),
              ),
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                facilityIcon(Icons.wifi, 'Wi-Fi'),
                facilityIcon(Icons.pool, 'Pool'),
                facilityIcon(Icons.restaurant, 'Dining'),
                facilityIcon(Icons.local_parking, 'Parking'),
              ],
            ),

            const SizedBox(height: 30),

            // Date Selection
            const Text(
              'Plan Your Stay',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF173D35),
              ),
            ),

            const SizedBox(height: 15),

            dateCard(
              'Check-in',
              checkInDate,
                  () => selectDate(true),
            ),

            const SizedBox(height: 12),

            dateCard(
              'Check-out',
              checkOutDate,
                  () => selectDate(false),
            ),

            const SizedBox(height: 25),

            // View Rooms Button
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/rooms');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF173D35),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 18,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Explore Available Rooms',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF173D35),
        onTap: (index) {
          if (index == 1) {
            Navigator.pushNamed(context, '/rooms');
          }

          if (index == 2) {
            Navigator.pushReplacementNamed(
              context,
              '/login',
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bed_outlined),
            label: 'Rooms',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Account',
          ),
        ],
      ),
    );
  }

  // Facility Widget
  Widget facilityIcon(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF173D35),
            size: 26,
          ),
        ),
        const SizedBox(height: 7),
        Text(label),
      ],
    );
  }

  // Date Card Widget
  Widget dateCard(
      String title,
      DateTime? date,
      VoidCallback onTap,
      ) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: const Icon(
          Icons.calendar_month,
          color: Color(0xFF173D35),
        ),
        title: Text(title),
        subtitle: Text(formatDate(date)),
        trailing: const Icon(Icons.keyboard_arrow_down),
        onTap: onTap,
      ),
    );
  }
}
