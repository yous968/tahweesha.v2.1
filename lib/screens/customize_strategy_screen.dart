// lib/screens/customize_strategy_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/budget_provider.dart';
import '../utils/app_colors.dart';

class CustomizeStrategyScreen extends StatefulWidget {
  const CustomizeStrategyScreen({super.key});

  @override
  State<CustomizeStrategyScreen> createState() => _CustomizeStrategyScreenState();
}

class _CustomizeStrategyScreenState extends State<CustomizeStrategyScreen> {
  late double _essentials;
  late double _lifestyle;
  late double _savings;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<BudgetProvider>(context, listen: false);
    _essentials = provider.essentials;
    _lifestyle = provider.lifestyle;
    _savings = provider.savings;
  }

  Color get _essentialsColor => Colors.white;
  Color get _lifestyleColor => Colors.grey;
  Color get _savingsColor => const Color(0xFF00E676); // Bright green

  @override
  Widget build(BuildContext context) {
    final total = _essentials + _lifestyle + _savings;
    final isValid = total.round() == 100;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Budgeting Preferences'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Customize Your Strategy',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Adjust your 50/30/20 rule based on your lifestyle.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
            ),
            const SizedBox(height: 30),

            // Horizontal Bar Chart
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.cardDark,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   ClipRRect(
                    borderRadius: BorderRadius.circular(20), // Circular ends
                    child: SizedBox(
                      height: 30, // Thicker bar
                      child: Row(
                        children: [
                          _buildBarSection(_essentials, _essentialsColor),
                          _buildBarSection(_lifestyle, _lifestyleColor),
                          _buildBarSection(_savings, _savingsColor),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Legend
                  Wrap(
                    spacing: 16,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      _buildLegendItem('Essentials', _essentials, _essentialsColor),
                      _buildLegendItem('Lifestyle', _lifestyle, _lifestyleColor),
                      _buildLegendItem('Tahweesha', _savings, _savingsColor),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Sliders
            _buildSliderSection('Essentials', 'Rent, groceries, utilities', _essentials, (val) {
              setState(() => _essentials = val);
            }),
            _buildSliderSection('Lifestyle', 'Dining out, hobbies, entertainment', _lifestyle, (val) {
              setState(() => _lifestyle = val);
            }),
            _buildSliderSection('Tahweesha', 'Savings & Investments', _savings, (val) {
              setState(() => _savings = val);
            }, isHighlighted: true),

            const SizedBox(height: 20),
            
            // Total Allocation Indicator
             Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isValid ? const Color(0xFF1B5E20) : AppColors.error.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isValid ? const Color(0xFF00E676) : AppColors.error)
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(isValid ? Icons.check_circle : Icons.error, color: isValid ? const Color(0xFF00E676) : AppColors.error, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Total Allocation: ${total.toStringAsFixed(0)}%',
                      style: TextStyle(
                        color: isValid ? const Color(0xFF00E676) : AppColors.error,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Apply Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: isValid ? () {
                  context.read<BudgetProvider>().updateStrategy(
                    essentials: _essentials,
                    lifestyle: _lifestyle,
                    savings: _savings,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text(
                        'Budget plan updated successfully!',
                        style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
                      ),
                      backgroundColor: const Color(0xFF00E676),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                  Future.delayed(const Duration(milliseconds: 500), () {
                    Navigator.pop(context);
                  });
                } : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00E676),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  disabledBackgroundColor: Colors.grey[800],
                  disabledForegroundColor: Colors.grey,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Apply Budget Plan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),
             const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildBarSection(double value, Color color) {
    // If value is 0, don't show (expanded with 0 flex errors, so check)
    if (value <= 0) return const SizedBox.shrink();
    return Expanded(
      flex: value.round(),
      child: Container(color: color),
    );
  }

  Widget _buildLegendItem(String label, double value, Color color) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text('$label ${value.toStringAsFixed(0)}%'),
      ],
    );
  }

  Widget _buildSliderSection(String title, String subtitle, double value, ValueChanged<double> onChanged, {bool isHighlighted = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isHighlighted ? const Color(0xFF00E676) : Colors.white,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.cardDark,
                borderRadius: BorderRadius.circular(8),
                border: isHighlighted ? Border.all(color: const Color(0xFF00E676)) : null,
              ),
              child: Text(
                '${value.toStringAsFixed(0)} %',
                style: TextStyle(fontWeight: FontWeight.bold, color: isHighlighted ? const Color(0xFF00E676) : Colors.white),
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: isHighlighted ? const Color(0xFF00E676) : Colors.white,
            thumbColor: isHighlighted ? const Color(0xFF00E676) : Colors.white,
            overlayColor: (isHighlighted ? const Color(0xFF00E676) : Colors.white).withOpacity(0.2),
            inactiveTrackColor: Colors.grey[800],
            trackHeight: 4.0,
          ),
          child: Slider(
            value: value,
            min: 0,
            max: 100,
            divisions: 100,
            onChanged: onChanged,
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
