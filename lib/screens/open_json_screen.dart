import 'package:flutter/material.dart';
import '../models/json_document.dart';
import '../theme/app_theme.dart';

class OpenJsonScreen extends StatefulWidget {
  final List<JsonDocument> files;
  final ValueChanged<JsonDocument> onSelectFile;

  const OpenJsonScreen({
    super.key,
    required this.files,
    required this.onSelectFile,
  });

  @override
  State<OpenJsonScreen> createState() => _OpenJsonScreenState();
}

class _OpenJsonScreenState extends State<OpenJsonScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final filtered = widget.files
        .where((f) => f.name.toLowerCase().contains(_query.trim().toLowerCase()))
        .toList()
      ..sort((a, b) => a.name.compareTo(b.name));

    return Scaffold(
      backgroundColor: c.canvas,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: c.surface,
                        border: Border.all(color: c.border),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.close, size: 20, color: c.ink),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Open JSON',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: c.ink,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 17),
              Text(
                'Choose a file',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: c.ink,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Browse your device for a .json file.',
                style: TextStyle(fontSize: 14, color: c.inkMuted),
              ),
              const SizedBox(height: 17),
              Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: c.surface,
                  border: Border.all(color: c.border),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, size: 18, color: c.inkMuted),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        onChanged: (v) => setState(() => _query = v),
                        style: TextStyle(fontSize: 13, color: c.ink),
                        decoration: InputDecoration(
                          hintText: 'Search JSON files',
                          hintStyle: TextStyle(fontSize: 13, color: c.inkMuted),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 17),
              Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: c.accentSoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.folder_outlined, size: 18, color: c.accentInk),
                        const SizedBox(width: 9),
                        Text(
                          'On My Device',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: c.accentInk,
                          ),
                        ),
                      ],
                    ),
                    Icon(Icons.keyboard_arrow_down, size: 18, color: c.accentInk),
                  ],
                ),
              ),
              const SizedBox(height: 17),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'JSON FILES',
                    style: AppTheme.mono(size: 11, color: c.accentInk),
                  ),
                  Text(
                    'Name A–Z',
                    style: TextStyle(fontSize: 12, color: c.inkMuted),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              Expanded(
                child: ListView.separated(
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 9),
                  itemBuilder: (context, index) {
                    final f = filtered[index];
                    return InkWell(
                      onTap: () => widget.onSelectFile(f),
                      borderRadius: BorderRadius.circular(11),
                      child: Container(
                        constraints: const BoxConstraints(minHeight: 64),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: c.surface,
                          border: Border.all(color: c.border),
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: c.accentSoft,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '{}',
                                style: AppTheme.mono(size: 15, color: c.accentInk),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    f.name,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: c.ink,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${f.updated} · ${f.byteSize} B',
                                    style: TextStyle(fontSize: 11, color: c.inkMuted),
                                  ),
                                ],
                              ),
                            ),
                            Text('›', style: TextStyle(fontSize: 21, color: c.inkMuted)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Row(
                children: [
                  Icon(Icons.lock_outline, size: 15, color: c.inkMuted),
                  const SizedBox(width: 7),
                  Text(
                    'Only JSON files are shown.',
                    style: TextStyle(fontSize: 12, color: c.inkMuted),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
