import 'package:flutter/material.dart';
import 'goals_screen.dart';
import '../models/focus_area.dart';

class FocusAreaScreen extends StatefulWidget {
  const FocusAreaScreen({super.key});

  @override
  State<FocusAreaScreen> createState() => _FocusAreaScreenState();
}

class _FocusAreaScreenState extends State<FocusAreaScreen> {
  final List<FocusArea> _focusAreas = [
    FocusArea(
      title: 'Career Growth',
      subtitle: 'Advance your professional journey',
      icon: Icons.work,
      color: const Color(0xFF667eea),
      gradient: [const Color(0xFF667eea), const Color(0xFF764ba2)],
    ),
    FocusArea(
      title: 'Self Development',
      subtitle: 'Build better habits and skills',
      icon: Icons.trending_up,
      color: const Color(0xFFf093fb),
      gradient: [const Color(0xFFf093fb), const Color(0xFFf5576c)],
    ),
    FocusArea(
      title: 'Mental Health',
      subtitle: 'Prioritize your well-being',
      icon: Icons.psychology,
      color: const Color(0xFF4facfe),
      gradient: [const Color(0xFF4facfe), const Color(0xFF00f2fe)],
    ),
    FocusArea(
      title: 'Finance',
      subtitle: 'Manage money and build wealth',
      icon: Icons.account_balance_wallet,
      color: const Color(0xFF43e97b),
      gradient: [const Color(0xFF43e97b), const Color(0xFF38f9d7)],
    ),
    FocusArea(
      title: 'Other',
      subtitle: 'Custom focus area',
      icon: Icons.add_circle_outline,
      color: const Color(0xFFfa709a),
      gradient: [const Color(0xFFfa709a), const Color(0xFFfee140)],
    ),
  ];

  FocusArea? _selectedArea;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // Title
            const Text(
              'Choose Your Focus Area',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 8),

            // Subtitle
            const Text(
              'Select what matters most to you. You can add more later.',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),

            const SizedBox(height: 32),

            // Focus Areas Grid
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.1,
                ),
                itemCount: _focusAreas.length,
                itemBuilder: (context, index) {
                  final area = _focusAreas[index];
                  final isSelected = _selectedArea == area;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedArea = area;
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: area.gradient,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: isSelected
                            ? Border.all(color: Colors.white, width: 3)
                            : null,
                        boxShadow: [
                          BoxShadow(
                            color: area.color.withValues(alpha: 0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          // Background pattern
                          Positioned(
                            top: -20,
                            right: -20,
                            child: Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),

                          // Content
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(area.icon, size: 32, color: Colors.white),
                                const Spacer(),
                                Text(
                                  area.title,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  area.subtitle,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.white.withValues(alpha: 0.8),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Selection indicator
                          if (isSelected)
                            Positioned(
                              top: 12,
                              right: 12,
                              child: Container(
                                width: 24,
                                height: 24,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.check,
                                  size: 16,
                                  color: Color(0xFF667eea),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // Continue Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _selectedArea != null
                    ? () => _navigateToGoals(context)
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF667eea),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Continue',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToGoals(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GoalsScreen(selectedFocusArea: _selectedArea!),
      ),
    );
  }
}
