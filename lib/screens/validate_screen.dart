import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/json_document.dart';
import '../theme/app_theme.dart';
import '../widgets/liquid_glass.dart';

class ValidateScreen extends StatefulWidget {
  final JsonDocument? document;
  final VoidCallback? onOpenEditor;

  const ValidateScreen({
    super.key,
    required this.document,
    this.onOpenEditor,
  });

  @override
  State<ValidateScreen> createState() => _ValidateScreenState();
}

class _ValidateScreenState extends State<ValidateScreen> {
  late JsonValidationResult _result;
  String _rootType = '—';
  int _keyCount = 0;
  int _maxDepth = 0;

  @override
  void initState() {
    super.initState();
    _runValidation();
  }

  @override
  void didUpdateWidget(covariant ValidateScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.document?.id != widget.document?.id ||
        oldWidget.document?.content != widget.document?.content) {
      _runValidation();
    }
  }

  void _runValidation() {
    final doc = widget.document;
    if (doc == null) {
      _result = const JsonValidationResult(
        status: ValidationStatus.draft,
        label: 'No File',
      );
      _rootType = '—';
      _keyCount = 0;
      _maxDepth = 0;
      return;
    }

    _result = JsonValidationResult.validate(doc.content);
    _rootType = '—';
    _keyCount = 0;
    _maxDepth = 0;

    if (_result.status == ValidationStatus.valid) {
      try {
        final decoded = jsonDecode(doc.content);
        _rootType = decoded is Map
            ? 'Object'
            : decoded is List
                ? 'Array'
                : decoded is String
                    ? 'String'
                    : decoded is num
                        ? 'Number'
                        : decoded is bool
                            ? 'Boolean'
                            : 'Null';
        final stats = _computeStats(decoded, 1);
        _keyCount = stats.$1;
        _maxDepth = stats.$2;
      } catch (_) {}
    }
  }

  (int, int) _computeStats(dynamic node, int depth) {
    if (node is Map) {
      var count = node.length;
      var maxD = depth;
      for (final value in node.values) {
        final sub = _computeStats(value, depth + 1);
        count += sub.$1;
        if (sub.$2 > maxD) maxD = sub.$2;
      }
      return (count, maxD);
    }
    if (node is List) {
      var count = node.length;
      var maxD = depth;
      for (final value in node) {
        final sub = _computeStats(value, depth + 1);
        count += sub.$1;
        if (sub.$2 > maxD) maxD = sub.$2;
      }
      return (count, maxD);
    }
    return (0, depth - 1);
  }

  void _revalidate() {
    setState(_runValidation);
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            _result.status == ValidationStatus.valid
                ? l10n.validateToastValid
                : _result.status == ValidationStatus.invalid
                    ? l10n.validateToastInvalid
                    : l10n.validateToastEmpty,
          ),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
    final doc = widget.document;
    final isValid = _result.status == ValidationStatus.valid;
    final isInvalid = _result.status == ValidationStatus.invalid;

    final statusColor = isValid
        ? c.valid
        : isInvalid
            ? c.error
            : c.inkMuted;
    final statusBg = isValid
        ? c.valid.withValues(alpha: 0.12)
        : isInvalid
            ? c.error.withValues(alpha: 0.12)
            : c.accentSoft;
    final statusIcon = isValid
        ? Icons.verified_rounded
        : isInvalid
            ? Icons.error_outline_rounded
            : Icons.description_outlined;

    return Scaffold(
      backgroundColor: c.canvas,
      body: GlassBackdrop(
        child: Column(
          children: [
            GlassBar(
              bottomBorder: true,
              child: SafeArea(
                bottom: false,
                child: SizedBox(
                  height: 54,
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back_ios_new_rounded,
                            size: 19, color: c.ink),
                        onPressed: () => Navigator.pop(context),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.validateTitle,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.3,
                                color: c.ink,
                              ),
                            ),
                            Text(
                              doc?.name ?? l10n.treeNoActiveFile,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.5,
                                color: c.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: l10n.validateRevalidate,
                        icon: Icon(Icons.refresh_rounded,
                            size: 21, color: c.accent),
                        onPressed: _revalidate,
                      ),
                      const SizedBox(width: 4),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Status hero card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: c.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isValid
                              ? c.valid.withValues(alpha: 0.35)
                              : isInvalid
                                  ? c.error.withValues(alpha: 0.35)
                                  : c.border,
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 58,
                            height: 58,
                            decoration: BoxDecoration(
                              color: statusBg,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(statusIcon,
                                size: 30, color: statusColor),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            isValid
                                ? l10n.validateValid
                                : isInvalid
                                    ? l10n.validateInvalid
                                    : (doc == null
                                        ? l10n.validateNoFile
                                        : l10n.validateEmptyDraft),
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.4,
                              color: c.ink,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            isValid
                                ? l10n.validatePassed(doc!.name)
                                : isInvalid
                                    ? (_result.errorTitle ??
                                        l10n.validateErrorFound)
                                    : (doc == null
                                        ? l10n.validateCreatePrompt
                                        : l10n.validateAddContentPrompt),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13.5,
                              color: c.inkMuted,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    if (isValid && doc != null) ...[
                      Row(
                        children: [
                          Expanded(
                            child: _StatCard(
                              label: l10n.validateRootType,
                              value: _rootType,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _StatCard(
                              label: l10n.validateKeysItems,
                              value: '$_keyCount',
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _StatCard(
                              label: l10n.validateMaxDepth,
                              value: '$_maxDepth',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      _StatCard(
                        label: l10n.validateFileSize,
                        value: l10n.validateBytes(doc.byteSize),
                      ),
                    ],

                    if (isInvalid && doc != null) ...[
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: c.surface,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: c.error.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                if (_result.errorLine != null)
                                  _ErrorBadge(
                                    label: l10n.validateLine(_result.errorLine!),
                                  ),
                                if (_result.errorCol != null) ...[
                                  const SizedBox(width: 8),
                                  _ErrorBadge(
                                    label: l10n.validateCol(_result.errorCol!),
                                  ),
                                ],
                              ],
                            ),
                            if (_result.errorHint != null &&
                                _result.errorHint!.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              Text(
                                _result.errorHint!,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  color: c.ink,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _revalidate,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: c.accent,
                              side: BorderSide(color: c.accentBorder),
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            icon: const Icon(Icons.refresh_rounded, size: 18),
                            label: Text(l10n.validateRevalidate),
                          ),
                        ),
                        if (widget.onOpenEditor != null) ...[
                          const SizedBox(width: 10),
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: widget.onOpenEditor,
                              style: FilledButton.styleFrom(
                                backgroundColor: c.accent,
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 13),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              icon: const Icon(Icons.edit_note_rounded,
                                  size: 18),
                              label: Text(
                                isInvalid
                                    ? l10n.treeFixInEditor
                                    : l10n.validateOpenEditor,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: c.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 11.5, color: c.inkMuted),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: c.ink,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorBadge extends StatelessWidget {
  final String label;

  const _ErrorBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: c.error.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: AppTheme.mono(
          size: 12,
          weight: FontWeight.w600,
          color: c.error,
        ),
      ),
    );
  }
}
