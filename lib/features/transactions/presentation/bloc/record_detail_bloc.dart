import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_extras.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class RecordDetailEvent {
  const RecordDetailEvent();
}

final class RecordDetailExtrasRequested extends RecordDetailEvent {
  const RecordDetailExtrasRequested(this.journalId);

  final String journalId;
}

final class RecordDetailAttachmentAdded extends RecordDetailEvent {
  const RecordDetailAttachmentAdded({
    required this.journalId,
    required this.sourceFilePath,
    required this.filename,
  });

  final String journalId;
  final String sourceFilePath;
  final String filename;
}

final class RecordDetailAttachmentOpenRequested extends RecordDetailEvent {
  const RecordDetailAttachmentOpenRequested(this.item);

  final AttachmentItem item;
}

final class RecordDetailAttachmentDeleted extends RecordDetailEvent {
  const RecordDetailAttachmentDeleted({
    required this.journalId,
    required this.localId,
  });

  final String journalId;
  final String localId;
}

final class RecordDetailEffectCleared extends RecordDetailEvent {
  const RecordDetailEffectCleared();
}

sealed class RecordDetailEffect {
  const RecordDetailEffect();
}

final class RecordDetailOpenFileReady extends RecordDetailEffect {
  const RecordDetailOpenFileReady({
    required this.path,
    required this.filename,
  });

  final String path;
  final String filename;
}

final class RecordDetailMessage extends RecordDetailEffect {
  const RecordDetailMessage(this.message, {this.isKey = false});

  final String message;
  final bool isKey;
}

final class RecordDetailState {
  const RecordDetailState({
    this.isLoading = false,
    this.isBusy = false,
    this.links = const <JournalLinkDisplay>[],
    this.attachments = const <AttachmentItem>[],
    this.effect,
  });

  final bool isLoading;
  final bool isBusy;
  final List<JournalLinkDisplay> links;
  final List<AttachmentItem> attachments;
  final RecordDetailEffect? effect;

  static const Object _unset = Object();

  RecordDetailState copyWith({
    bool? isLoading,
    bool? isBusy,
    List<JournalLinkDisplay>? links,
    List<AttachmentItem>? attachments,
    Object? effect = _unset,
  }) {
    return RecordDetailState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      links: links ?? this.links,
      attachments: attachments ?? this.attachments,
      effect: identical(effect, _unset)
          ? this.effect
          : effect as RecordDetailEffect?,
    );
  }
}

class RecordDetailBloc extends Bloc<RecordDetailEvent, RecordDetailState> {
  RecordDetailBloc(this._repository) : super(const RecordDetailState()) {
    on<RecordDetailExtrasRequested>(_onExtrasRequested);
    on<RecordDetailAttachmentAdded>(_onAttachmentAdded);
    on<RecordDetailAttachmentOpenRequested>(_onAttachmentOpenRequested);
    on<RecordDetailAttachmentDeleted>(_onAttachmentDeleted);
    on<RecordDetailEffectCleared>(_onEffectCleared);
  }

  final TransactionsRepository _repository;

  Future<void> _onExtrasRequested(
    RecordDetailExtrasRequested event,
    Emitter<RecordDetailState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    final result = await _repository.getRecordExtras(event.journalId);
    result.fold(
      (_) => emit(state.copyWith(isLoading: false)),
      (extras) => emit(
        state.copyWith(
          isLoading: false,
          links: extras.links,
          attachments: extras.attachments,
        ),
      ),
    );
  }

  Future<void> _onAttachmentAdded(
    RecordDetailAttachmentAdded event,
    Emitter<RecordDetailState> emit,
  ) async {
    emit(state.copyWith(isBusy: true));
    final result = await _repository.queueAttachmentUpload(
      journalId: event.journalId,
      sourceFilePath: event.sourceFilePath,
      filename: event.filename,
    );
    await result.fold(
      (error) async {
        emit(
          state.copyWith(
            isBusy: false,
            effect: RecordDetailMessage(error.displayMessage),
          ),
        );
      },
      (_) async {
        final refreshed = await _repository.getRecordExtras(event.journalId);
        refreshed.fold(
          (_) => emit(state.copyWith(isBusy: false)),
          (extras) => emit(
            state.copyWith(
              isBusy: false,
              links: extras.links,
              attachments: extras.attachments,
              effect: const RecordDetailMessage(
                'transactions.attachment_added_offline',
                isKey: true,
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _onAttachmentOpenRequested(
    RecordDetailAttachmentOpenRequested event,
    Emitter<RecordDetailState> emit,
  ) async {
    emit(state.copyWith(isBusy: true));
    final result = await _repository.resolveAttachmentFilePath(event.item);
    result.fold(
      (error) => emit(
        state.copyWith(
          isBusy: false,
          effect: RecordDetailMessage(error.displayMessage),
        ),
      ),
      (path) => emit(
        state.copyWith(
          isBusy: false,
          effect: RecordDetailOpenFileReady(
            path: path,
            filename: event.item.filename,
          ),
        ),
      ),
    );
  }

  Future<void> _onAttachmentDeleted(
    RecordDetailAttachmentDeleted event,
    Emitter<RecordDetailState> emit,
  ) async {
    emit(state.copyWith(isBusy: true));
    final result = await _repository.deleteAttachment(event.localId);
    await result.fold(
      (error) async {
        emit(
          state.copyWith(
            isBusy: false,
            effect: RecordDetailMessage(error.displayMessage),
          ),
        );
      },
      (_) async {
        final refreshed = await _repository.getRecordExtras(event.journalId);
        refreshed.fold(
          (_) => emit(state.copyWith(isBusy: false)),
          (extras) => emit(
            state.copyWith(
              isBusy: false,
              links: extras.links,
              attachments: extras.attachments,
            ),
          ),
        );
      },
    );
  }

  void _onEffectCleared(
    RecordDetailEffectCleared event,
    Emitter<RecordDetailState> emit,
  ) {
    if (state.effect != null) {
      emit(state.copyWith(effect: null));
    }
  }
}
