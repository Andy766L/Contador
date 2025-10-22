import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:cronometro/features/timer/domain/repositories/timer_repository.dart';

part 'timer_event.dart';
part 'timer_state.dart';

/// The TimerBloc class in Dart is responsible for managing timer events and states, utilizing a
/// TimerRepository for functionality like starting, ticking, pausing, and resetting timers.
class TimerBloc extends Bloc<TimerEvent, TimerState> {
  TimerBloc({required TimerRepository timerRepository, required int initialDuration})
      : _timerRepository = timerRepository,
        _initialDuration = initialDuration,
        super(TimerInitial(initialDuration)) {
    // Registro de los manejadores de eventos
    on<TimerStarted>(_onStarted);
    on<TimerTicked>(_onTicked);
    on<TimerPaused>(_onPaused);
    on<TimerReset>(_onReset);
    on<TimerLapPressed>(_onLapPressed);
    _lastSetDuration = initialDuration;
  }

  final TimerRepository _timerRepository;
  final int _initialDuration;
  late int _lastSetDuration;

  // Almacena la suscripción al Stream del Ticker para poder controlarla (cancelar/pausar)
  StreamSubscription<int>? _tickerSubscription;

  // Método crucial: Cancela la suscripción al stream cuando el BLoC ya no es necesario (evita fugas de memoria).
  @override
  Future<void> close() {
    _tickerSubscription?.cancel();
    return super.close();
  }

  void _onStarted(TimerStarted event, Emitter<TimerState> emit) {
    _tickerSubscription?.cancel(); // Cancela cualquier temporizador anterior
    _lastSetDuration = event.duration;
    emit(TimerTicking(event.duration, elapsedTime: 0, initialDuration: event.duration));

    // Escucha el stream del repositorio y, por cada valor (tick), añade un evento interno TimerTicked.
    _tickerSubscription = _timerRepository.ticker().listen((ticks) => add(TimerTicked(
          duration: event.duration - ticks,
          elapsedTime: ticks,
          initialDuration: event.duration,
        )));
  }

  void _onTicked(TimerTicked event, Emitter<TimerState> emit) {
    emit(
      // Si la duración es mayor a 0, sigue en Ticking; si no, ha Terminado.
      event.duration > 0
          ? TimerTicking(
              event.duration,
              elapsedTime: event.elapsedTime,
              initialDuration: event.initialDuration,
              laps: state.laps,
            )
          : const TimerFinished(),
    );
  }

  void _onPaused(TimerPaused event, Emitter<TimerState> emit) {
    if (state is TimerTicking) {
      final tickingState = state as TimerTicking;
      // Pausa el stream del Ticker y regresa al estado Initial con el tiempo actual
      _tickerSubscription?.cancel(); // En este ejemplo, simplemente cancelamos la suscripción
      emit(TimerInitial(tickingState.duration));
    }
  }

  void _onReset(TimerReset event, Emitter<TimerState> emit) {
    // Cancela el Ticker y vuelve al estado Initial con la duración por defecto
    _tickerSubscription?.cancel();
    emit(TimerInitial(_lastSetDuration));
  }

  void _onLapPressed(TimerLapPressed event, Emitter<TimerState> emit) {
    if (state is TimerTicking) {
      final tickingState = state as TimerTicking;
      final newLaps = List<int>.from(tickingState.laps)..add(tickingState.duration);
      emit(TimerTicking(
        tickingState.duration,
        elapsedTime: tickingState.elapsedTime,
        initialDuration: tickingState.initialDuration,
        laps: newLaps,
      ));
    }
  }
}
