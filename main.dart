import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyWidgetApp());
}

class MyWidgetApp extends StatelessWidget {
  const MyWidgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: const CounterWidgetScreen(),
    );
  }
}

class CounterWidgetScreen extends StatefulWidget {
  const CounterWidgetScreen({super.key});

  @override
  State<CounterWidgetScreen> createState() => _CounterWidgetScreenState();
}

class _CounterWidgetScreenState extends State<CounterWidgetScreen> {
  int _count = 0;

  void _increment() {
    HapticFeedback.lightImpact(); // Легка вібрація при натисканні
    setState(() {
      _count++;
    });
  }

  void _reset() {
    HapticFeedback.mediumImpact();
    setState(() {
      _count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Мій перший віджет'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: _reset,
            icon: const Icon(Icons.refresh),
            tooltip: 'Скинути',
          ),
        ],
      ),
      body: Center(
        child: GestureDetector(
          onTap: _increment,
          child: Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(36),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF2575FC).withOpacity(0.4),
                  blurRadius: 25,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$_count',
                  style: const TextStyle(
                    fontSize: 72,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'НАТИСНИ НА МЕНЕ',
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 1.5,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
