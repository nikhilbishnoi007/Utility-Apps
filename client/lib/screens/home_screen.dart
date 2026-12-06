import 'package:flutter/material.dart';
import 'package:multiple_screens/models/utilityitem_model.dart';
import 'package:multiple_screens/screens/bmi_screen.dart';
import 'package:multiple_screens/screens/calculator_screen.dart';
import 'package:multiple_screens/screens/todo_screen.dart';
import 'package:multiple_screens/widgets/home_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static final List<UtilityItemModel> _items = [
    UtilityItemModel(
      title: 'Calculator',
      subtitle: 'Quick arithmetic',
      icon: Icons.calculate_rounded,
      color: const Color(0xFF02569B),
      builder: (context) => const Calculator(),
    ),
    UtilityItemModel(
      title: 'BMI Calculator',
      subtitle: 'Check your BMI',
      icon: Icons.monitor_weight_rounded,
      color: const Color(0xFF2E9E6B),
      builder: (context) => const BmiScreen(),
    ),
    UtilityItemModel(
      title: 'Todo',
      subtitle: 'Track your tasks',
      icon: Icons.checklist_rounded,
      color: const Color(0xFFE8833A),
      builder: (context) => const TodoScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Utility Apps',
                style: textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Everyday tools in one place',
                style: textTheme.bodyLarge?.copyWith(color: Colors.grey[600]),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: GridView.builder(
                  itemCount: _items.length + 1,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.95,
                  ),
                  itemBuilder: (context, index) {
                    if (index == _items.length) {
                      return const ComingSoonCard();
                    }
                    final item = _items[index];
                    return UtilityCard(item: item);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
