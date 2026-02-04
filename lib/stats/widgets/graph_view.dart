import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../data/model.dart';

class PriceChart extends StatelessWidget {
  final GraphData data;

  const PriceChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colorScheme.outlineVariant.withOpacity(0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Price Action',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                _legend(colorScheme),
              ],
            ),
            const SizedBox(height: 24),
            AspectRatio(
              aspectRatio: 1.7,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: colorScheme.outlineVariant.withOpacity(0.3),
                      strokeWidth: 1,
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 30,
                        getTitlesWidget: (value, meta) {
                          if (value % 10 != 0) return const SizedBox();
                          return Text(
                            value.toInt().toString(),
                            style: TextStyle(
                              color: colorScheme.onSurfaceVariant,
                              fontSize: 10,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  lineBarsData: [
                    _ma50Line(colorScheme),
                    _closeLine(colorScheme),
                  ],
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      tooltipBgColor: colorScheme.surfaceVariant,
                      getTooltipItems: (touchedSpots) {
                        return touchedSpots.map((spot) {
                          return LineTooltipItem(
                            spot.y.toStringAsFixed(2),
                            TextStyle(color: colorScheme.onSurfaceVariant, fontWeight: FontWeight.bold),
                          );
                        }).toList();
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  LineChartBarData _closeLine(ColorScheme colorScheme) {
    return LineChartBarData(
      spots: data.price
          .asMap()
          .entries
          .map((e) => FlSpot(e.key.toDouble(), e.value.close))
          .toList(),
      isCurved: true,
      curveSmoothness: 0.35,
      color: colorScheme.primary,
      dotData: const FlDotData(show: false),
      belowBarData: BarAreaData(
        show: true,
        gradient: LinearGradient(
          colors: [
            colorScheme.primary.withOpacity(0.2),
            colorScheme.primary.withOpacity(0.0),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      barWidth: 3,
    );
  }

  LineChartBarData _ma50Line(ColorScheme colorScheme) {
    return LineChartBarData(
      spots: data.ma50
          .asMap()
          .entries
          .where((e) => e.value.value != null)
          .map((e) => FlSpot(e.key.toDouble(), e.value.value!))
          .toList(),
      isCurved: true,
      color: colorScheme.secondary.withOpacity(0.6),
      dotData: const FlDotData(show: false),
      barWidth: 2,
      dashArray: [5, 5],
    );
  }

  Widget _legend(ColorScheme colorScheme) {
    return Row(
      children: [
        _LegendItem(color: colorScheme.primary, label: 'Close'),
        const SizedBox(width: 16),
        _LegendItem(color: colorScheme.secondary.withOpacity(0.6), label: 'MA 50', isDashed: true),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final bool isDashed;

  const _LegendItem({required this.color, required this.label, this.isDashed = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 3,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
