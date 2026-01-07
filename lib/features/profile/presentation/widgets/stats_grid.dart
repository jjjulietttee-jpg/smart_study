import 'package:flutter/material.dart';
import '../../data/models/stat_item.dart';
import 'stat_card.dart';

class StatsGrid extends StatelessWidget {
  final List<StatItem> statsItems;

  const StatsGrid({
    super.key,
    required this.statsItems,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1,
      ),
      itemCount: statsItems.length,
      itemBuilder: (context, index) {
        final item = statsItems[index];
        return StatCard(
          title: item.title,
          value: item.value,
          icon: item.icon,
          color: item.color,
        );
      },
    );
  }
}

