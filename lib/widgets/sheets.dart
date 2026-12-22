import 'package:material_ui/material_ui.dart';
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
                    Text('DOCUMENT TOOLS', style: AppTheme.mono(size: 10, color: c.accentInk)),
                    const SizedBox(height: 4),
                    Text(
                      'Document actions',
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
            title: 'Format JSON',
            subtitle: 'Apply consistent indentation',
            onTap: () {
              Navigator.pop(ctx);
              onFormat();
            },
          ),
          const SizedBox(height: 5),
          _SheetCommand(
            icon: Icons.compress,
            title: 'Minify JSON',
            subtitle: 'Remove spaces and line breaks',
            onTap: () {
              Navigator.pop(ctx);
              onMinify();
            },
          ),
          const SizedBox(height: 5),
          _SheetCommand(
            icon: Icons.check,
            title: 'Validate JSON',
            subtitle: 'Check for syntax errors',
            onTap: () {
              Navigator.pop(ctx);
              onValidate();
            },
          ),
          const SizedBox(height: 5),
          _SheetCommand(
            icon: Icons.copy_outlined,
            title: 'Copy JSON',
            subtitle: 'Copy text to the clipboard',
            onTap: () {
              Navigator.pop(ctx);
              onCopy();
            },
          ),
          const SizedBox(height: 5),
          _SheetCommand(
            icon: Icons.ios_share,
            title: 'Share file',
            subtitle: 'Send a .json copy',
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

Future<String?> showSaveJsonDialog(BuildContext context, {required String initialName}) {
  final c = context.colors;
  final controller = TextEditingController(text: initialName);
  return showDialog<String>(
    context: context,
    barrierColor: const Color(0xC7070910),
    builder: (ctx) => Dialog(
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
                      Text('SAVE TO DEVICE', style: AppTheme.mono(size: 10, color: c.accentInk)),
                      const SizedBox(height: 5),
                      Text(
                        'Save JSON',
                        style: TextStyle(fontSize: 23, fontWeight: FontWeight.w700, color: c.ink),
                      ),
                    ],
                  ),
                ),
                _SheetCloseBtn(onTap: () => Navigator.pop(ctx)),
              ],
            ),
            const SizedBox(height: 15),
            Text(
              'Choose a name and location for this JSON file.',
              style: TextStyle(fontSize: 13, color: c.inkMuted),
            ),
            const SizedBox(height: 15),
            Text('File name', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: c.ink)),
            const SizedBox(height: 7),
            TextField(
              controller: controller,
              style: AppTheme.mono(size: 14, color: c.ink),
              decoration: InputDecoration(
                filled: true,
                fillColor: c.surface,
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: c.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: c.accentBorder),
                ),
              ),
            ),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: c.editorBg,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.folder_outlined, size: 17, color: c.accentInk),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text('On My Device', style: TextStyle(fontSize: 12, color: c.inkMuted)),
                  ),
                  Icon(Icons.chevron_right, size: 15, color: c.inkMuted),
                ],
              ),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: c.surface,
                        foregroundColor: c.ink,
                        side: BorderSide(color: c.border),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Cancel', style: TextStyle(fontWeight: FontWeight.w600)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(ctx, controller.text),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: c.accent,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Save', style: TextStyle(fontWeight: FontWeight.w600)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

Future<void> showShareJsonSheet(
  BuildContext context, {
  required String fileName,
  required int byteSize,
  required VoidCallback onCopy,
  required ValueChanged<String> onShareDest,
}) {
  final c = context.colors;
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
                    Text('SHARE A COPY', style: AppTheme.mono(size: 10, color: c.accentInk)),
                    const SizedBox(height: 4),
                    Text(
                      'Share JSON',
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
                    Text('JSON document · $byteSize B', style: TextStyle(fontSize: 11, color: c.inkMuted)),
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
                  Text('Copy JSON', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: c.ink)),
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
