// lib/screens/attendance_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../screens/summary_screen.dart';
import 'attendance_provider.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4F46E5),
        foregroundColor: Colors.white,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Daily Attendance',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            Text('June 10',
                style: TextStyle(fontSize: 12, color: Colors.white70)),
          ],
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          // ── Stats bar ──────────────────────────────────────────────────
          Consumer<AttendanceProvider>(
            builder: (context, provider, _) {
              return Container(
                color: const Color(0xFF4F46E5),
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatItem(
                        label: 'Total',
                        value: provider.totalStudents.toString(),
                        icon: Icons.people_rounded,
                      ),
                      _Divider(),
                      _StatItem(
                        label: 'Present',
                        value: provider.presentCount.toString(),
                        icon: Icons.check_circle_rounded,
                        color: const Color(0xFF6EE7B7),
                      ),
                      _Divider(),
                      _StatItem(
                        label: 'Absent',
                        value: provider.absentCount.toString(),
                        icon: Icons.cancel_rounded,
                        color: const Color(0xFFFCA5A5),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          // ── Student list ───────────────────────────────────────────────
          Expanded(
            child: Consumer<AttendanceProvider>(
              builder: (context, provider, _) {
                final students = provider.students;
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: students.length,
                  itemBuilder: (context, index) {
                    final student = students[index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: student.isPresent
                            ? const Color(0xFFECFDF5)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: student.isPresent
                              ? const Color(0xFF6EE7B7)
                              : const Color(0xFFE5E7EB),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: CheckboxListTile(
                        // ── Core: CheckboxListTile value from provider state ──
                        value: student.isPresent,
                        // ── Core: checkbox tap → update state via provider ──
                        onChanged: (_) =>
                            provider.toggleAttendance(student.id),

                        contentPadding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        activeColor: const Color(0xFF10B981),
                        checkColor: Colors.white,
                        side: const BorderSide(
                            color: Color(0xFFD1D5DB), width: 1.8),
                        checkboxShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),

                        // Avatar
                        secondary: CircleAvatar(
                          radius: 20,
                          backgroundColor: student.isPresent
                              ? const Color(0xFF10B981)
                              : const Color(0xFF4F46E5),
                          child: Text(
                            _initials(student.name),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),

                        title: Text(
                          student.name,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF111827),
                          ),
                        ),
                        subtitle: Text(
                          student.isPresent ? 'Present ✓' : 'Absent',
                          style: TextStyle(
                            fontSize: 12,
                            color: student.isPresent
                                ? const Color(0xFF10B981)
                                : const Color(0xFF9CA3AF),
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        controlAffinity: ListTileControlAffinity.trailing,
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // ── Submit button (placeholder — Screen 2 will be added later) ──
          Container(
            padding: EdgeInsets.fromLTRB(
                16, 12, 16, MediaQuery.of(context).padding.bottom + 12),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Navigate to Summary Screen (coming next)
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SummaryScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4F46E5),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),

                ),

                child: const Text(

                  'Submit',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
  }
}

// ── Helper widgets ──────────────────────────────────────────────────────────

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatItem({
    required this.label,
    required this.value,
    required this.icon,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 4),
        Text(value,
            style: TextStyle(
                color: color,
                fontSize: 22,
                fontWeight: FontWeight.w800)),
        Text(label,
            style: const TextStyle(color: Colors.white70, fontSize: 11)),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
        width: 1, height: 40, color: Colors.white.withValues(alpha: 0.3));
  }
}

