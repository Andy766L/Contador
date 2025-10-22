import 'package:cronometro/features/timer/domain/entities/ticker.dart';
import 'package:cronometro/features/timer/domain/repositories/timer_repository.dart';

class TimerRepositoryImpl implements TimerRepository {
  const TimerRepositoryImpl(this._ticker);

  final Ticker _ticker;

  @override
  Stream<int> ticker() => _ticker.tick();
}
