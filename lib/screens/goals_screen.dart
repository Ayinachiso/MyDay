import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import '../models/focus_area.dart';

class GoalsScreen extends StatefulWidget {
  final FocusArea selectedFocusArea;

  const GoalsScreen({super.key, required this.selectedFocusArea});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  final List<TextEditingController> _goalControllers = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];

  final List<String> _suggestedGoals = [
    'Improve my productivity and time management',
    'Build better daily habits and routines',
    'Learn new skills and grow professionally',
    'Maintain better work-life balance',
    'Track my progress and celebrate wins',
    'Stay motivated and focused on my goals',
  ];

  @override
  void dispose() {
    for (var controller in _goalControllers) {
      controller.dispose();
    }
    super.dispose();
  }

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

            // Progress indicator
            Row(
              children: [
                _buildProgressStep(1, true),
                _buildProgressLine(true),
                _buildProgressStep(2, true),
                _buildProgressLine(true),
                _buildProgressStep(3, true),
              ],
            ),

            const SizedBox(height: 32),

            // Title
            Text(
              'Set Your ${widget.selectedFocusArea.title} Goals',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 8),

            // Subtitle
            const Text(
              'What do you want to achieve? We\'ll help you get there.',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),

            const SizedBox(height: 32),

            // Goals Input
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Goals',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Goal input fields
                    ...List.generate(3, (index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: TextField(
                          controller: _goalControllers[index],
                          decoration: InputDecoration(
                            hintText: 'Goal ${index + 1}',
                            hintStyle: TextStyle(color: Colors.grey[400]),
                            filled: true,
                            fillColor: Colors.grey[50],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.all(16),
                          ),
                          maxLines: 2,
                        ),
                      );
                    }),

                    const SizedBox(height: 24),

                    // Suggested Goals
                    const Text(
                      'Suggested Goals',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Suggested goals chips
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _suggestedGoals.map((goal) {
                        return GestureDetector(
                          onTap: () => _addSuggestedGoal(goal),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(
                                0xFF667eea,
                              ).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(
                                  0xFF667eea,
                                ).withValues(alpha: 0.3),
                              ),
                            ),
                            child: Text(
                              goal,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF667eea),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Continue Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => _navigateToDashboard(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF667eea),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Start My Journey',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressStep(int step, bool isCompleted) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: isCompleted ? const Color(0xFF667eea) : Colors.grey[300],
        shape: BoxShape.circle,
      ),
      child: Center(
        child: isCompleted
            ? const Icon(Icons.check, color: Colors.white, size: 20)
            : Text(
                step.toString(),
                style: TextStyle(
                  color: Colors.grey[600],
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  Widget _buildProgressLine(bool isCompleted) {
    return Expanded(
      child: Container(
        height: 2,
        color: isCompleted ? const Color(0xFF667eea) : Colors.grey[300],
      ),
    );
  }

  void _addSuggestedGoal(String goal) {
    // Find the first empty goal field and add the suggested goal
    for (int i = 0; i < _goalControllers.length; i++) {
      if (_goalControllers[i].text.isEmpty) {
        _goalControllers[i].text = goal;
        break;
      }
    }
  }

  void _navigateToDashboard(BuildContext context) {
    // TODO: Save goals to user profile
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const DashboardScreen()),
    );
  }
}
