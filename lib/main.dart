import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RowsColumnsApp());
}

class RowsColumnsApp extends StatelessWidget {
  const RowsColumnsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rows & Columns',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const RowsColumnsScreen(),
    );
  }
}

class RowsColumnsScreen extends StatelessWidget {
  const RowsColumnsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Rows & Columns',
          style: TextStyle(
            color: Color(0xFF2D3436),
            fontWeight: FontWeight.bold,
            fontSize: 26,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Row 1: Red Box + Green Box
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _ColoredBox(
                  color: const Color(0xFFE74C3C),
                  label: 'Red',
                ),
                const SizedBox(width: 20),
                _ColoredBox(
                  color: const Color(0xFF2ECC71),
                  label: 'Green',
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Row 2: Blue Box + Orange Box
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _ColoredBox(
                  color: const Color(0xFF3498DB),
                  label: 'Blue',
                ),
                const SizedBox(width: 20),
                _ColoredBox(
                  color: const Color(0xFFF39C12),
                  label: 'Orange',
                ),
              ],
            ),
            const SizedBox(height: 40),
            // Credit
            Column(
              children: [
                Text(
                  'Created by Habibun-najal K. Kayting',
                  style: TextStyle(
                    fontSize: 13,
                    color: const Color(0xFFB0BEC5).withValues(alpha: 0.9),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${DateTime.now().year} © All Rights Reserved',
                  style: TextStyle(
                    fontSize: 10,
                    color: const Color(0xFFCFD8DC).withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ColoredBox extends StatelessWidget {
  final Color color;
  final String label;

  const _ColoredBox({
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 195,
      height: 200,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(150),
        border: Border.all(
          color: Colors.white,
          width: 8,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }
}