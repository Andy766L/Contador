import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cronometro/features/timer/application/timer_bloc.dart';

/// The TimerText class is a StatelessWidget in Dart that displays a timer in minutes and seconds
/// format.
class TimerText extends StatelessWidget {
  const TimerText({super.key});

  Future<int?> _showDurationPicker(BuildContext context) async {
    final TextEditingController controller = TextEditingController();
    return showDialog<int?>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Establecer duración (segundos)'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(hintText: 'Ej: 60'),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancelar'),
              onPressed: () {
                Navigator.of(dialogContext).pop(null);
              },
            ),
            TextButton(
              child: const Text('Aceptar'),
              onPressed: () {
                final int? duration = int.tryParse(controller.text);
                Navigator.of(dialogContext).pop(duration);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<TimerBloc>().state;
    final duration = state.duration;
    final displayTime = duration;

    final minutesStr = ((displayTime / 60) % 60).floor().toString().padLeft(
          2,
          '0',
        );
    final secondsStr = (displayTime % 60).floor().toString().padLeft(2, '0');

    return InkWell(
      onTap: () async {
        if (state is TimerInitial) {
          final newDuration = await _showDurationPicker(context);
          if (newDuration != null && newDuration > 0) {
            context.read<TimerBloc>().add(TimerStarted(duration: newDuration));
          }
        }
      },
      child: Text(
        '$minutesStr:$secondsStr',
        style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: Colors.black),
      ),
    );
  }
}