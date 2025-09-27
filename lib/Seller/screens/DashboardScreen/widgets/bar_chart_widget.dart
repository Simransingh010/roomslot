import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:hill_quest/utils/theme/custom_themes/text_theme.dart';
import 'package:intl/intl.dart';
import 'package:hill_quest/data/remote_service/models/response_models/dashboard_response_model.dart';

class BarChartWidget extends StatelessWidget {
  final Earnings earnings;

  const BarChartWidget({
    Key? key,
    required this.earnings,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    if (earnings.monthlyData.every((value) => value == 0)) {
      return _buildEmptyState(context, isDarkMode);
    }

    final double maxY =
        earnings.monthlyData.reduce((a, b) => a > b ? a : b).toDouble();
    final double roundedMaxY = (maxY * 1.2).ceil().toDouble();

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E1E1E) : const Color(0xFFF5F7FA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Monthly Earnings',
            style: RTextTheme.lightTextTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.blueGrey[800],
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Total Earnings: ₹${NumberFormat('#,##0').format(earnings.total)}',
            style: RTextTheme.lightTextTheme.bodyMedium?.copyWith(
                  color: isDarkMode ? Colors.white70 : Colors.blueGrey[600],
                ),
          ),
          const SizedBox(height: 24),
          AspectRatio(
            aspectRatio: 1.7,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                barGroups: _createBarGroups(),
                minY: 0,
                maxY: roundedMaxY,
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        int index = value.toInt();
                        if (index >= 0 && index < earnings.labels.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(earnings.labels[index].substring(0, 3),
                                style: TextStyle(
                                    fontSize: 10, fontWeight: FontWeight.bold)),
                          );
                        }
                        return Text('');
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 60,
                      getTitlesWidget: (value, meta) {
                        if (value == 0) return const Text('₹0');
                        String label =
                            '₹${(value / 100000).toStringAsFixed(1)}L';
                        return Text(
                          label,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        );
                      },
                      interval: roundedMaxY / 5,
                    ),
                  ),
                  rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: roundedMaxY / 5,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: isDarkMode ? Colors.grey[800] : Colors.grey[300],
                      strokeWidth: 1,
                    );
                  },
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border(
                    bottom: BorderSide(
                      color: isDarkMode ? Colors.grey[700]! : Colors.grey[400]!,
                      width: 1
                    ),
                    left: BorderSide(
                      color: isDarkMode ? Colors.grey[700]! : Colors.grey[400]!,
                      width: 1
                    ),
                  ),
                ),
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      String month = earnings.labels[groupIndex];
                      double value = rod.toY;
                      return BarTooltipItem(
                        '$month\n₹${NumberFormat('#,##0').format(value)}',
                        const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<BarChartGroupData> _createBarGroups() {
    return List.generate(earnings.monthlyData.length, (index) {
      double value = earnings.monthlyData[index].toDouble();
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: value,
            color: value > 0 ? Colors.blue[400] : Colors.grey[300],
            width: 16,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      );
    });
  }

  Widget _buildEmptyState(BuildContext context, bool isDarkMode) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E1E1E) : const Color(0xFFF5F7FA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'No Earnings Data',
            style: RTextTheme.lightTextTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.blueGrey[800],
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Start selling to see your monthly earnings!',
            style: RTextTheme.lightTextTheme.bodyMedium?.copyWith(
                  color: isDarkMode ? Colors.white70 : Colors.blueGrey[600],
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Icon(
            Icons.bar_chart,
            size: 80,
            color: isDarkMode ? Colors.grey[700] : Colors.blueGrey[300],
          ),
        ],
      ),
    );
  }
}
