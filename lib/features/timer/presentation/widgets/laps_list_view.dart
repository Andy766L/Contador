import 'package:flutter/material.dart';

class LapsListView extends StatelessWidget {
  const LapsListView({super.key, required this.laps});

  final List<int> laps;

  String _formatDuration(int duration) {
    final minutesStr = ((duration / 60) % 60).floor().toString().padLeft(2, '0');
    final secondsStr = (duration % 60).floor().toString().padLeft(2, '0');
    return '$minutesStr:$secondsStr';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: laps.length,
        itemBuilder: (context, index) {
          final lap = laps[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 4),
            child: ListTile(
              leading: Text(
                'Lap ${index + 1}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              trailing: Text(
                _formatDuration(lap),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          );
        },
      ),
    );
  }
}
