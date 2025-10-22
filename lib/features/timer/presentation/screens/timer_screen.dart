import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cronometro/features/timer/application/timer_bloc.dart';
import 'package:cronometro/features/timer/data/repositories/timer_repository_impl.dart';
import 'package:cronometro/features/timer/domain/entities/ticker.dart';
import 'package:cronometro/features/timer/presentation/widgets/timer_view.dart';
import 'package:audioplayers/audioplayers.dart';

/// The TimerScreen class is a StatelessWidget that provides a TimerBloc to its child TimerView.
class TimerScreen extends StatelessWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Aquí conectamos todo: Ticker -> RepositoryImpl -> BLoC
    return BlocProvider(
      create: (_) => TimerBloc(timerRepository: TimerRepositoryImpl(Ticker()), initialDuration: 60),
      child: BlocListener<TimerBloc, TimerState>(
        listener: (context, state) {
          if (state is TimerFinished) {
            AudioPlayer().play(AssetSource('audio/aire-la-rosa-188442622.mp3'));
          }
        },
        child: const TimerView(),
      ),
    );
  }
}