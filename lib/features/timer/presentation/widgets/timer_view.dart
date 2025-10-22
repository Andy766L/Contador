import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cronometro/features/timer/application/timer_bloc.dart';
import 'package:cronometro/features/timer/presentation/widgets/actions_buttons.dart';
import 'package:cronometro/features/timer/presentation/widgets/background.dart';
import 'package:cronometro/features/timer/presentation/widgets/laps_list_view.dart';
import 'package:cronometro/features/timer/presentation/widgets/timer_text.dart';

/// The TimerView class in Dart defines a widget for displaying a timer with associated actions in a
/// responsive layout.
class TimerView extends StatelessWidget {
  const TimerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Timer')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              const Background(),
              _TimerView(),
            ],
          );
        },
      ),
    );
  }
}

/// The _TimerView class is a StatelessWidget in Dart that displays a TimerText widget with specified
/// vertical padding and ActionButtons below it.
class _TimerView extends StatelessWidget {
  const _TimerView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimerBloc, TimerState>(
      builder: (context, state) {
        final double progress =
            state.initialDuration == 0 ? 0.0 : state.duration / state.initialDuration;

        return LayoutBuilder(builder: (context, constraints) {
          final isPortrait = constraints.maxHeight > constraints.maxWidth;

          if (isPortrait) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const SizedBox(height: 50),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 300,
                      height: 300,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 15,
                        backgroundColor: Colors.grey.shade300,
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(Colors.pinkAccent),
                      ),
                    ),
                    const TimerText(),
                    const Positioned(
                      bottom: 50,
                      child: ActionsButtons(),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                if (state.laps.isNotEmpty)
                  Expanded(
                    child: LapsListView(laps: state.laps),
                  ),
              ],
            );
          } else {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 300,
                      height: 300,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 15,
                        backgroundColor: Colors.grey.shade300,
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(Colors.pinkAccent),
                      ),
                    ),
                    const TimerText(),
                    const Positioned(
                      bottom: 50,
                      child: ActionsButtons(),
                    ),
                  ],
                ),
                if (state.laps.isNotEmpty)
                  Expanded(
                    child: LapsListView(laps: state.laps),
                  ),
              ],
            );
          }
        });
      },
    );
  }
}