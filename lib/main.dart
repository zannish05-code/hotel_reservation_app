
import 'package:flutter/material.dart';
import 'signup_page.dart';
import 'login_page.dart';
import 'dashboard_page.dart';
import 'room_list_page.dart';

void main() {
  runApp(const HotelApp());
}

class HotelApp extends StatelessWidget {
  const HotelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lumé Hotel',

      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF173D35),
        scaffoldBackgroundColor: const Color(0xFFF5F1E8),

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF173D35),
        ),

        fontFamily: 'Roboto',
      ),

      initialRoute: '/signup',

      routes: {
        '/signup': (context) => const SignupPage(),
        '/login': (context) => const LoginPage(),
        '/dashboard': (context) => const DashboardPage(),
        '/rooms': (context) => const RoomListPage(),
      },
    );
  }
}
