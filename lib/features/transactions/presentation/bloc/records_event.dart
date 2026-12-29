import 'package:amberfly/core/utils/period_utils.dart';

sealed class RecordsEvent {
  const RecordsEvent();
}

final class RecordsStarted extends RecordsEvent {
  const RecordsStarted();
}

final class RecordsRefreshed extends RecordsEvent {
  const RecordsRefreshed();
}

final class RecordsLoadMoreRequested extends RecordsEvent {
  const RecordsLoadMoreRequested();
}

final class RecordsPeriodShifted extends RecordsEvent {
  const RecordsPeriodShifted(this.delta);

  final int delta;
}

final class RecordsPeriodSelected extends RecordsEvent {
  const RecordsPeriodSelected(this.period);

  final PeriodRange period;
}

final class RecordsJumpToCurrentRequested extends RecordsEvent {
  const RecordsJumpToCurrentRequested();
}

final class RecordsDisplayOptionsChanged extends RecordsEvent {
  const RecordsDisplayOptionsChanged({
    required this.mode,
    required this.showTotal,
    required this.carryOver,
  });

  final PeriodMode mode;
  final bool showTotal;
  final bool carryOver;
}

final class RecordsDeleteRequested extends RecordsEvent {
  const RecordsDeleteRequested(this.localId);

  final String localId;
}

final class RecordsRestoreRequested extends RecordsEvent {
  const RecordsRestoreRequested(this.localId);

  final String localId;
}

final class RecordsEffectCleared extends RecordsEvent {
  const RecordsEffectCleared();
}
