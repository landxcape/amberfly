import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/sync/presentation/bloc/sync_bloc.dart';
import 'package:amberfly/features/sync/presentation/widgets/sync_queue_sheet.dart';
import 'package:amberfly/features/sync/presentation/widgets/sync_status_presentation.dart';
import 'package:amberfly/shared/widgets/sync_status_pill.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Non-glass subtle status dot placed inside top header chrome. Shows a quiet
/// `8dp` dot when synced, and adds a compact inline label (`Offline`,
/// `Server down`, `Auth error`, `N pending`, `N failed`, `Syncing...`) only
/// when actionable. Safe inside `RefractGlass` (never nests `BackdropFilter`).
class SyncStatusDotAdapter extends StatelessWidget {
  const SyncStatusDotAdapter({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<SyncBloc, SyncState>(
      buildWhen: (prev, curr) {
        if (prev.runtimeType != curr.runtimeType) return true;
        if (prev is SyncLoaded && curr is SyncLoaded) {
          return prev.status != curr.status ||
              prev.lastResult != curr.lastResult ||
              prev.actionError != curr.actionError;
        }
        return true;
      },
      builder: (context, state) {
        final (color, shortLabel, semanticLabel) = () {
          if (state is! SyncLoaded) {
            return (palette.incomeText, null, 'sync.pill_synced'.tr());
          }
          final pres = resolveSyncPresentation(
            palette,
            state.status,
            lastResult: state.lastResult,
            actionError: state.actionError,
          );
          if (!pres.isActionable) {
            return (pres.color, null, pres.title);
          }
          final semantic = pres.detail != null ? '${pres.title} · ${pres.detail}' : pres.title;
          return (pres.color, pres.shortLabel, semantic);
        }();

        return Semantics(
          button: true,
          label: semanticLabel,
          hint: 'sync.pill_hint'.tr(),
          child: Tooltip(
            message: semanticLabel,
            child: InkWell(
              onTap: () => SyncQueueSheet.show(
                context,
                bloc: context.read<SyncBloc>(),
              ),
              borderRadius: AppRadius.brStadium,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minWidth: AppSpacing.minTouchTarget,
                  minHeight: AppSpacing.minTouchTarget,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s8),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: AppSpacing.s8,
                        height: AppSpacing.s8,
                        decoration: ShapeDecoration(
                          color: color,
                          shape: const OvalBorder(),
                        ),
                      ),
                      if (shortLabel != null) ...[
                        const SizedBox(width: AppSpacing.s6),
                        Text(
                          shortLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelSmall?.copyWith(
                            color: color,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Smart adapter rendering a compact subtle [SyncStatusPill] **only when
/// actionable**. Returns `SizedBox.shrink()` when healthy and synced so headers stay calm.
class SyncStatusPillAdapter extends StatelessWidget {
  const SyncStatusPillAdapter({
    super.key,
    this.onOpenBackup,
    this.showWhenSynced = false,
  });

  final VoidCallback? onOpenBackup;
  final bool showWhenSynced;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    return BlocBuilder<SyncBloc, SyncState>(
      buildWhen: (prev, curr) {
        if (prev.runtimeType != curr.runtimeType) return true;
        if (prev is SyncLoaded && curr is SyncLoaded) {
          return prev.status != curr.status ||
              prev.lastResult != curr.lastResult ||
              prev.actionError != curr.actionError;
        }
        return true;
      },
      builder: (context, state) {
        if (state is! SyncLoaded) {
          if (!showWhenSynced) return const SizedBox.shrink();
          return SyncStatusPill(
            kind: SyncBadgeKind.synced,
            label: 'sync.pill_synced'.tr(),
            semanticHint: 'sync.pill_hint'.tr(),
            onTap: () => SyncQueueSheet.show(
              context,
              bloc: context.read<SyncBloc>(),
            ),
          );
        }

        final pres = resolveSyncPresentation(
          palette,
          state.status,
          lastResult: state.lastResult,
          actionError: state.actionError,
        );

        if (!pres.isActionable && !showWhenSynced) {
          return const SizedBox.shrink();
        }

        return SyncStatusPill(
          kind: pres.kind,
          label: pres.shortLabel,
          semanticHint: 'sync.pill_hint'.tr(),
          onTap: () => SyncQueueSheet.show(
            context,
            bloc: context.read<SyncBloc>(),
          ),
        );
      },
    );
  }
}
