import 'package:amberfly/core/constants/domain_constants.dart';

class JournalLinkDisplay {
  const JournalLinkDisplay({
    required this.id,
    required this.linkTypeName,
    required this.directionLabel,
    required this.otherJournalId,
    this.otherDescription,
    this.notes,
  });

  final String id;
  final String linkTypeName;
  final String directionLabel;
  final String otherJournalId;
  final String? otherDescription;
  final String? notes;

  String get displayTarget =>
      (otherDescription != null && otherDescription!.trim().isNotEmpty)
          ? otherDescription!.trim()
          : '#$otherJournalId';
}

class AttachmentItem {
  const AttachmentItem({
    required this.localId,
    this.remoteId,
    required this.attachableId,
    required this.filename,
    this.title,
    this.mime,
    this.size,
    this.localPath,
    required this.syncState,
    this.lastError,
  });

  final String localId;
  final String? remoteId;
  final String attachableId;
  final String filename;
  final String? title;
  final String? mime;
  final int? size;
  final String? localPath;
  final String syncState;
  final String? lastError;

  bool get isPending =>
      syncState == SyncStates.pendingCreate ||
      syncState == SyncStates.pendingDelete;

  bool get isFailed => syncState == SyncStates.failed;

  bool get hasLocalFile => localPath != null && localPath!.trim().isNotEmpty;

  String get displayName =>
      (title != null && title!.trim().isNotEmpty) ? title!.trim() : filename;
}

class RecordExtras {
  const RecordExtras({
    this.links = const <JournalLinkDisplay>[],
    this.attachments = const <AttachmentItem>[],
  });

  final List<JournalLinkDisplay> links;
  final List<AttachmentItem> attachments;
}
