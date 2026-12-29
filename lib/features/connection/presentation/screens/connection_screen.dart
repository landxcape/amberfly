import 'package:amberfly/core/constants/route_constants.dart';
import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/connection/domain/entities/connection_entity.dart';
import 'package:amberfly/features/connection/presentation/bloc/connection_bloc.dart';
import 'package:amberfly/features/connection/presentation/widgets/connection_form_sections.dart';
import 'package:amberfly/features/sync/presentation/bloc/sync_bloc.dart';
import 'package:amberfly/features/sync/presentation/widgets/sync_status_presentation.dart';
import 'package:amberfly/shared/widgets/buttons/primary_button.dart';
import 'package:amberfly/shared/widgets/layout/sliver_floating_chrome.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart' hide ConnectionState;

class ConnectionScreen extends StatelessWidget {
  const ConnectionScreen({
    super.key,
    this.isOnboarding = false,
  });

  final bool isOnboarding;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ConnectionBloc>(
      create: (_) => sl<ConnectionBloc>()..add(const ConnectionEvent.started()),
      child: _ConnectionScreenView(isOnboarding: isOnboarding),
    );
  }
}

class _ConnectionScreenView extends StatefulWidget {
  const _ConnectionScreenView({required this.isOnboarding});

  final bool isOnboarding;

  @override
  State<_ConnectionScreenView> createState() => _ConnectionScreenViewState();
}

class _ConnectionScreenViewState extends State<_ConnectionScreenView> {
  final TextEditingController _urlController = TextEditingController();
  final TextEditingController _tokenController = TextEditingController();
  final FocusNode _urlFocusNode = FocusNode();
  final FocusNode _tokenFocusNode = FocusNode();
  bool _didHydrateInitial = false;

  @override
  void initState() {
    super.initState();
    _hydrateFromConnection(_extractConnection(context.read<ConnectionBloc>().state));
    _urlFocusNode.addListener(_handleUrlFocusChange);
  }

  @override
  void dispose() {
    _urlFocusNode.removeListener(_handleUrlFocusChange);
    _urlFocusNode.dispose();
    _tokenFocusNode.dispose();
    _urlController.dispose();
    _tokenController.dispose();
    super.dispose();
  }

  ConnectionEntity _extractConnection(ConnectionState state) => switch (state) {
        ConnectionLoaded(:final connection) => connection,
        ConnectionConnected(:final connection) => connection,
        ConnectionDisconnected(:final connection) => connection,
        ConnectionLoading(:final currentConnection) => currentConnection ?? const ConnectionEntity(),
        ConnectionError(:final lastConnection) => lastConnection ?? const ConnectionEntity(),
        ConnectionInitial() => const ConnectionEntity(),
      };

  void _hydrateFromConnection(ConnectionEntity connection) {
    if (_didHydrateInitial) return;
    if (connection.serverUrl != null && connection.serverUrl!.isNotEmpty) {
      _urlController.text = connection.serverUrl!;
      _didHydrateInitial = true;
    }
  }

  void _handleUrlFocusChange() {
    if (!mounted || _urlFocusNode.hasFocus) return;
    context.read<ConnectionBloc>().add(ConnectionEvent.urlValidated(_urlController.text));
  }

  String? _fieldErrorText(ConnectionFieldError? error) => switch (error) {
        null => null,
        ConnectionFieldError.required => 'common.required_field'.tr(),
        ConnectionFieldError.invalidUrl => 'connection.invalid_url'.tr(),
        ConnectionFieldError.httpsRequired => 'connection.https_required'.tr(),
      };

  void _submit() {
    context.read<ConnectionBloc>().add(
          ConnectionEvent.submitRequested(
            serverUrl: _urlController.text,
            token: _tokenController.text,
          ),
        );
  }

  Future<void> _confirmDisconnect() async {
    final bloc = context.read<ConnectionBloc>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('connection.disconnect'.tr()),
        content: Text('connection.disconnect_confirm'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text('common.cancel'.tr()),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text('common.confirm'.tr()),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      bloc.add(const ConnectionEvent.disconnectRequested());
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final motionDuration = AppMotion.durationFor(context, AppMotion.standard);
    final mediaPadding = MediaQuery.paddingOf(context);
    final topInset = mediaPadding.top;
    final bottomInset = mediaPadding.bottom;
    final header = Row(
      children: [
        if (!widget.isOnboarding)
          const Padding(
            padding: EdgeInsets.only(left: AppSpacing.s4),
            child: BackButton(),
          ),
        Expanded(
          child: ScrollingPageHeader(title: 'connection.title'.tr()),
        ),
      ],
    );

    return Scaffold(
      extendBody: true,
      backgroundColor: palette.bg,
      body: BlocConsumer<ConnectionBloc, ConnectionState>(
        listener: (context, state) {
          if (state is ConnectionConnected) {
            _hydrateFromConnection(state.connection);
            context.read<SyncBloc>().add(const SyncEvent.syncRequested());
            final version = state.connection.serverVersion ?? '';
            final message = version.isNotEmpty
                ? 'connection.probe_success'.tr(namedArgs: {'version': version})
                : 'connection.connected_status'.tr();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message), duration: AppMotion.snackDuration),
            );
            if (widget.isOnboarding) {
              context.go(RouteConstants.root);
            }
          } else if (state is ConnectionDisconnected) {
            _urlController.clear();
            _tokenController.clear();
            _didHydrateInitial = false;
            context.read<SyncBloc>().add(const SyncEvent.refreshRequested());
          } else if (state is ConnectionLoaded) {
            _hydrateFromConnection(state.connection);
          }
        },
        builder: (context, state) {
          final bloc = context.read<ConnectionBloc>();
          final connection = _extractConnection(state);
          final isLoading = state is ConnectionLoading;
          final error = state is ConnectionError ? state.error : null;

          return Stack(
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  if (topInset > 0) SliverTopInsetSpacer(topInset),
                  SliverToBoxAdapter(child: header),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.screenHorizontal,
                      AppSpacing.s16,
                      AppSpacing.screenHorizontal,
                      bottomInset + AppSpacing.s24,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                    BlocBuilder<SyncBloc, SyncState>(
                      buildWhen: (prev, curr) {
                        if (prev.runtimeType != curr.runtimeType) return true;
                        if (prev is SyncLoaded && curr is SyncLoaded) {
                          return prev.status != curr.status ||
                              prev.lastResult != curr.lastResult ||
                              prev.actionError != curr.actionError;
                        }
                        return false;
                      },
                      builder: (context, syncState) {
                        final syncPres = syncState is SyncLoaded
                            ? resolveSyncPresentation(
                                palette,
                                syncState.status,
                                lastResult: syncState.lastResult,
                                actionError: syncState.actionError,
                              )
                            : null;
                        return ConnectionStatusBadge(
                          connection: connection,
                          isLoading: isLoading,
                          isOffline: error?.isOfflineOrTransient ?? false,
                          syncPresentation: syncPres,
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.s16),
                    Text(
                      'connection.subtitle'.tr(),
                      style: textTheme.bodyMedium?.copyWith(color: palette.textSecondary),
                    ),
                    const SizedBox(height: AppSpacing.s24),
                    AnimatedSize(
                      duration: motionDuration,
                      curve: AppMotion.curve,
                      alignment: Alignment.topCenter,
                      child: error != null
                          ? Padding(
                              padding: const EdgeInsets.only(bottom: AppSpacing.s16),
                              child: ConnectionErrorBanner(
                                error: error,
                                onRetry: _submit,
                                onDismiss: () => bloc.add(const ConnectionEvent.errorCleared()),
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                    ConnectionFieldLabel(label: 'connection.server_url_label'.tr()),
                    const SizedBox(height: AppSpacing.s8),
                    Semantics(
                      label: 'connection.server_url_label'.tr(),
                      textField: true,
                      child: TextField(
                        controller: _urlController,
                        focusNode: _urlFocusNode,
                        enabled: !isLoading,
                        keyboardType: TextInputType.url,
                        textInputAction: TextInputAction.next,
                        autocorrect: false,
                        enableSuggestions: false,
                        decoration: InputDecoration(
                          hintText: 'connection.server_url_hint'.tr(),
                          errorText: _fieldErrorText(state.urlError),
                          prefixIcon: const Icon(Icons.dns_outlined, size: AppSpacing.iconSm),
                        ),
                        onChanged: (_) {
                          if (state.urlError != null) {
                            bloc.add(const ConnectionEvent.urlChanged());
                          }
                        },
                        onSubmitted: (_) {
                          bloc.add(ConnectionEvent.urlValidated(_urlController.text));
                          _tokenFocusNode.requestFocus();
                        },
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s16),
                    ConnectionFieldLabel(label: 'connection.pat_label'.tr()),
                    const SizedBox(height: AppSpacing.s8),
                    Semantics(
                      label: 'connection.pat_label'.tr(),
                      textField: true,
                      obscured: state.obscureToken,
                      child: TextField(
                        controller: _tokenController,
                        focusNode: _tokenFocusNode,
                        enabled: !isLoading,
                        obscureText: state.obscureToken,
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          hintText: 'connection.pat_hint'.tr(),
                          errorText: _fieldErrorText(state.tokenError),
                          prefixIcon: const Icon(Icons.key_outlined, size: AppSpacing.iconSm),
                          suffixIcon: ConstrainedBox(
                            constraints: const BoxConstraints(
                              minWidth: AppSpacing.minTouchTarget,
                              minHeight: AppSpacing.minTouchTarget,
                            ),
                            child: IconButton(
                              tooltip: 'connection.pat_label'.tr(),
                              icon: Icon(
                                state.obscureToken
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                size: AppSpacing.iconSm,
                              ),
                              onPressed: () =>
                                  bloc.add(const ConnectionEvent.obscureTokenToggled()),
                            ),
                          ),
                        ),
                        onChanged: (_) {
                          if (state.tokenError != null) {
                            bloc.add(const ConnectionEvent.tokenChanged());
                          }
                        },
                        onSubmitted: (_) => _submit(),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s16),
                    GrainSurface(
                      borderRadius: AppRadius.br16,
                      color: palette.surface,
                      borderSide: BorderSide(
                        color: palette.border.withValues(alpha: 0.45),
                        width: AppSpacing.hairlineBorder,
                      ),
                      grainStrength: 0.045,
                      child: Semantics(
                        label: 'connection.insecure_http_label'.tr(),
                        toggled: state.allowInsecureHttp,
                        child: SwitchListTile(
                          value: state.allowInsecureHttp,
                          onChanged: isLoading
                              ? null
                              : (value) => bloc.add(
                                    ConnectionEvent.insecureHttpToggled(
                                      allowInsecureHttp: value,
                                      serverUrl: _urlController.text,
                                    ),
                                  ),
                          title: Text(
                            'connection.insecure_http_label'.tr(),
                            style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br16),
                        ),
                      ),
                    ),
                    AnimatedSize(
                      duration: motionDuration,
                      curve: AppMotion.curve,
                      alignment: Alignment.topCenter,
                      child: state.allowInsecureHttp
                          ? const Padding(
                              padding: EdgeInsets.only(top: AppSpacing.s12),
                              child: ConnectionInsecureWarningBanner(),
                            )
                          : const SizedBox.shrink(),
                    ),
                    const SizedBox(height: AppSpacing.s12),
                    const ConnectionTailscaleTipCard(),
                    const SizedBox(height: AppSpacing.s24),
                    Semantics(
                      button: true,
                      enabled: !isLoading,
                      label: isLoading ? 'common.loading'.tr() : 'connection.test_connection'.tr(),
                      child: PrimaryButton(
                        label: 'connection.test_connection'.tr(),
                        icon: Icons.link_rounded,
                        isLoading: isLoading,
                        onPressed: _submit,
                      ),
                    ),
                    if (!widget.isOnboarding && connection.isConnected) ...[
                      const SizedBox(height: AppSpacing.s12),
                      SizedBox(
                        height: AppSpacing.minTouchTarget,
                        child: OutlinedButton.icon(
                          onPressed: isLoading ? null : _confirmDisconnect,
                          icon: const Icon(Icons.link_off_rounded, size: AppSpacing.iconSm),
                          label: Text('connection.disconnect'.tr()),
                        ),
                      ),
                    ],
                    if (widget.isOnboarding) ...[
                      const SizedBox(height: AppSpacing.s12),
                      SizedBox(
                        height: AppSpacing.minTouchTarget,
                        child: TextButton(
                          onPressed: isLoading ? null : () => context.go(RouteConstants.root),
                          child: Text('connection.skip_offline'.tr()),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    ),
    StatusBarFadeOverlay(topInset: topInset),
  ],
);
        },
      ),
    );
  }
}
