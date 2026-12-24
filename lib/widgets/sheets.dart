import 'package:material_ui/material_ui.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_theme.dart';

Future<void> showDocumentActionsSheet(
  BuildContext context, {
  required VoidCallback onFormat,
  required VoidCallback onMinify,
  required VoidCallback onValidate,
  required VoidCallback onCopy,
  required VoidCallback onShare,
}) {
  final c = context.colors;
  final l10n = AppLocalizations.of(context);
  return showModalBottomSheet(
    context: context,
    backgroundColor: c.surface,
    shape: RoundedRectangleBorder(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      side: BorderSide(color: c.borderStrong),
    ),
    builder: (ctx) => Padding(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 34,
            height: 4,
            decoration: BoxDecoration(
              color: c.inkDim,
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.sheetDocumentTools, style: AppTheme.mono(size: 10, color: c.accentInk)),
                    const SizedBox(height: 4),
                    Text(
                      l10n.sheetDocumentActions,
                      style: TextStyle(fontSize: 23, fontWeight: FontWeight.w700, color: c.ink),
                    ),
                  ],
                ),
              ),
              _SheetCloseBtn(onTap: () => Navigator.pop(ctx)),
            ],
          ),
          const SizedBox(height: 12),
          _SheetCommand(
            icon: Icons.format_align_left,
            title: l10n.menuFormatJson,
            subtitle: l10n.sheetFormatSubtitle,
            onTap: () {
              Navigator.pop(ctx);
              onFormat();
            },
          ),
          const SizedBox(height: 5),
          _SheetCommand(
            icon: Icons.compress,
            title: l10n.menuMinifyJson,
            subtitle: l10n.sheetMinifySubtitle,
            onTap: () {
              Navigator.pop(ctx);
              onMinify();
            },
          ),
          const SizedBox(height: 5),
          _SheetCommand(
            icon: Icons.check,
            title: l10n.menuValidateJson,
            subtitle: l10n.sheetValidateSubtitle,
            onTap: () {
              Navigator.pop(ctx);
              onValidate();
            },
          ),
          const SizedBox(height: 5),
          _SheetCommand(
            icon: Icons.copy_outlined,
            title: l10n.menuCopyJson,
            subtitle: l10n.sheetCopySubtitle,
            onTap: () {
              Navigator.pop(ctx);
              onCopy();
            },
          ),
          const SizedBox(height: 5),
          _SheetCommand(
            icon: Icons.ios_share,
            title: l10n.menuShareFile,
            subtitle: l10n.sheetShareSubtitle,
            onTap: () {
              Navigator.pop(ctx);
              onShare();
            },
          ),
        ],
      ),
    ),
  );
}

enum SaveDestination { inApp, device }

class SaveJsonResult {
  final String fileName;
  final SaveDestination destination;

  const SaveJsonResult({
    required this.fileName,
    required this.destination,
  });
}

Future<SaveJsonResult?> showSaveJsonDialog(
  BuildContext context, {
  required String initialName,
  bool showDestinations = true,
}) {
  return showDialog<SaveJsonResult>(
    context: context,
    barrierColor: const Color(0xC7070910),
    builder: (_) => _SaveJsonDialog(
      initialName: initialName,
      showDestinations: showDestinations,
    ),
  );
}

class _SaveJsonDialog extends StatefulWidget {
  final String initialName;
  final bool showDestinations;

  const _SaveJsonDialog({
    required this.initialName,
    required this.showDestinations,
  });

  @override
  State<_SaveJsonDialog> createState() => _SaveJsonDialogState();
}

class _SaveJsonDialogState extends State<_SaveJsonDialog> {
  static final RegExp _invalidChars = RegExp(r'[\\/:*?"<>|]');
  late final TextEditingController _controller;
  SaveDestination _destination = SaveDestination.inApp;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialName.trim().isEmpty
        ? 'untitled.json'
        : widget.initialName.trim();
    _controller = TextEditingController(text: initial);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String? _validateAndNormalize() {
    final l10n = AppLocalizations.of(context);
    var raw = _controller.text.trim();
    if (raw.isEmpty) {
      setState(() => _errorText = l10n.sheetFileNameEmpty);
      return null;
    }
    if (!raw.toLowerCase().endsWith('.json')) {
      raw = '$raw.json';
    }
    final baseName = raw.substring(0, raw.length - 5).trim();
    if (baseName.isEmpty) {
      setState(() => _errorText = l10n.sheetFileNameEmpty);
      return null;
    }
    if (_invalidChars.hasMatch(baseName)) {
      setState(() => _errorText = l10n.sheetInvalidChars);
      return null;
    }
    return raw;
  }

  void _submit([SaveDestination? overrideDestination]) {
    final normalized = _validateAndNormalize();
    if (normalized == null) return;
    Navigator.pop(
      context,
      SaveJsonResult(
        fileName: normalized,
        destination: overrideDestination ?? _destination,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
    return Dialog(
      backgroundColor: c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: c.borderStrong),
      ),
      child: Padding(
        padding: const EdgeInsets.all(19),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.showDestinations
                            ? l10n.sheetSaveJsonUpper
                            : l10n.sheetRenameFileUpper,
                        style: AppTheme.mono(size: 10, color: c.accentInk),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        widget.showDestinations
                            ? l10n.sheetSaveJson
                            : l10n.sheetRenameJson,
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w700,
                          color: c.ink,
                        ),
                      ),
                    ],
                  ),
                ),
                _SheetCloseBtn(onTap: () => Navigator.pop(context)),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              l10n.sheetFileName,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: c.ink,
              ),
            ),
            const SizedBox(height: 7),
            TextField(
              controller: _controller,
              onChanged: (_) {
                if (_errorText != null) setState(() => _errorText = null);
              },
              style: AppTheme.mono(size: 14, color: c.ink),
              decoration: InputDecoration(
                filled: true,
                fillColor: c.surface,
                errorText: _errorText,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: c.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: c.accentBorder),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: c.error),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: c.error),
                ),
              ),
            ),
            if (widget.showDestinations) ...[
              const SizedBox(height: 16),
              Text(
                l10n.sheetStorageDestination,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: c.ink,
                ),
              ),
              const SizedBox(height: 8),
              _SaveDestinationTile(
                icon: Icons.smartphone_rounded,
                title: l10n.sheetInApp,
                subtitle: l10n.sheetInAppSubtitle,
                selected: _destination == SaveDestination.inApp,
                onTap: () => setState(() => _destination = SaveDestination.inApp),
              ),
              const SizedBox(height: 8),
              _SaveDestinationTile(
                icon: Icons.folder_open_rounded,
                title: l10n.sheetOnDevice,
                subtitle: l10n.sheetOnDeviceSubtitle,
                selected: _destination == SaveDestination.device,
                showChevron: true,
                onTap: () => _submit(SaveDestination.device),
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: c.surface,
                        foregroundColor: c.ink,
                        side: BorderSide(color: c.border),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        l10n.commonCancel,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: ElevatedButton(
                      onPressed: _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: c.accent,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        widget.showDestinations
                            ? l10n.commonSave
                            : l10n.commonRename,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SaveDestinationTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final bool showChevron;
  final VoidCallback onTap;

  const _SaveDestinationTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    this.showChevron = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Material(
      color: selected ? c.accentSoft : c.editorBg,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? c.accentBorder : c.border,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: selected ? c.accent.withValues(alpha: 0.16) : c.surface,
                  borderRadius: BorderRadius.circular(9),
                ),
                alignment: Alignment.center,
                child: Icon(
                  icon,
                  size: 18,
                  color: selected ? c.accentInk : c.inkMuted,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: c.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 11.5, color: c.inkMuted),
                    ),
                  ],
                ),
              ),
              if (showChevron)
                Icon(Icons.chevron_right_rounded, size: 18, color: c.inkMuted)
              else if (selected)
                Icon(Icons.check_circle_rounded, size: 18, color: c.accentInk),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> showShareJsonSheet(
  BuildContext context, {
  required String fileName,
  required int byteSize,
  required VoidCallback onCopy,
  required ValueChanged<String> onShareDest,
}) {
  final c = context.colors;
  final l10n = AppLocalizations.of(context);
  return showModalBottomSheet(
    context: context,
    backgroundColor: c.surface,
    shape: RoundedRectangleBorder(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      side: BorderSide(color: c.borderStrong),
    ),
    builder: (ctx) => Padding(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 34,
            height: 4,
            decoration: BoxDecoration(color: c.inkDim, borderRadius: BorderRadius.circular(5)),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.sheetShareCopyUpper, style: AppTheme.mono(size: 10, color: c.accentInk)),
                    const SizedBox(height: 4),
                    Text(
                      l10n.sheetShareJson,
                      style: TextStyle(fontSize: 23, fontWeight: FontWeight.w700, color: c.ink),
                    ),
                  ],
                ),
              ),
              _SheetCloseBtn(onTap: () => Navigator.pop(ctx)),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: c.editorBg, borderRadius: BorderRadius.circular(10)),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(color: c.accentSoft, borderRadius: BorderRadius.circular(9)),
                  alignment: Alignment.center,
                  child: Text('{}', style: AppTheme.mono(size: 17, color: c.accentInk)),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(fileName, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: c.ink)),
                    const SizedBox(height: 4),
                    Text(l10n.sheetJsonDocBytes(byteSize), style: TextStyle(fontSize: 11, color: c.inkMuted)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _ShareDestTile(
                label: 'AirDrop',
                color: const Color(0xFF443B77),
                icon: Icons.wifi_tethering,
                onTap: () {
                  Navigator.pop(ctx);
                  onShareDest('AirDrop');
                },
              ),
              const SizedBox(width: 10),
              _ShareDestTile(
                label: 'Messages',
                color: const Color(0xFF174D39),
                icon: Icons.chat_bubble_outline,
                onTap: () {
                  Navigator.pop(ctx);
                  onShareDest('Messages');
                },
              ),
              const SizedBox(width: 10),
              _ShareDestTile(
                label: 'Mail',
                color: const Color(0xFF234671),
                icon: Icons.mail_outline,
                onTap: () {
                  Navigator.pop(ctx);
                  onShareDest('Mail');
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () {
              Navigator.pop(ctx);
              onCopy();
            },
            borderRadius: BorderRadius.circular(9),
            child: Container(
              height: 47,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(color: c.editorBg, borderRadius: BorderRadius.circular(9)),
              child: Row(
                children: [
                  Icon(Icons.copy_outlined, size: 17, color: c.accentInk),
                  const SizedBox(width: 9),
                  Text(l10n.menuCopyJson, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: c.ink)),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _SheetCloseBtn extends StatelessWidget {
  final VoidCallback onTap;
  const _SheetCloseBtn({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(color: c.editorBg, borderRadius: BorderRadius.circular(10)),
        child: Icon(Icons.close, size: 18, color: c.inkMuted),
      ),
    );
  }
}

class _SheetCommand extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SheetCommand({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      child: Container(
        constraints: const BoxConstraints(minHeight: 55),
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
        decoration: BoxDecoration(color: c.editorBg, borderRadius: BorderRadius.circular(9)),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark
                    ? c.accentSoft
                    : const Color(0xFFECEAFF),
                borderRadius: BorderRadius.circular(9),
              ),
              alignment: Alignment.center,
              child: Icon(icon, size: 18, color: c.accentInk),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: c.ink)),
                  const SizedBox(height: 3),
                  Text(subtitle, style: TextStyle(fontSize: 11, color: c.inkMuted)),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 16, color: c.inkMuted),
          ],
        ),
      ),
    );
  }
}

class _ShareDestTile extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  const _ShareDestTile({
    required this.label,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: Container(
          height: 78,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
          decoration: BoxDecoration(color: c.editorBg, borderRadius: BorderRadius.circular(9)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 39,
                height: 39,
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, size: 19, color: Colors.white),
              ),
              const SizedBox(height: 5),
              Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: c.ink)),
            ],
          ),
        ),
      ),
    );
  }
}
