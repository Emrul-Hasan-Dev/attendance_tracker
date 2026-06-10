// app.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'Screen/attendance_provider.dart';
import 'Screen/attendance_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AttendanceProvider(),
      child: MaterialApp(
        title: 'Attendance Tracker',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: const Color(0xFF4F46E5),
        ),
        home: const AttendanceScreen(),
      ),
    );
  }
}