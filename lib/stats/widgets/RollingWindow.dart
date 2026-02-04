import 'package:flutter/material.dart';
import 'package:stockstats/stats/data/model.dart';

class Rollingwindow extends StatelessWidget {
  final RWindowEntry rw;

  const Rollingwindow({super.key, required this.rw});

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
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Rolling Window Analysis',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 20),
            _buildHeader(context),
            const SizedBox(height: 12),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: rw.items.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) => _buildRow(context, rw.items[index]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final style = Theme.of(context).textTheme.labelLarge?.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.bold,
        );
    return Row(
      children: [
        Expanded(flex: 2, child: Text('Period', style: style)),
        Expanded(flex: 3, child: Text('Resistance', style: style)),
        Expanded(flex: 2, child: Center(child: Text('Range', style: style))),
        Expanded(flex: 3, child: Text('Support', style: style, textAlign: TextAlign.end)),
      ],
    );
  }

  Widget _buildRow(BuildContext context, RWindowItem item) {
    final textStyle = Theme.of(context).textTheme.bodyMedium;
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(item.resistance.day, style: textStyle?.copyWith(fontWeight: FontWeight.w500)),
          ),
          Expanded(
            flex: 3,
            child: Text(item.resistance.value, style: textStyle),
          ),
          Expanded(
            flex: 2,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  item.support.range,
                  style: const TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              item.support.support,
              style: textStyle,
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
