import 'package:material_ui/material_ui.dart';
import '../l10n/generated/app_localizations.dart';
import '../providers/locale_provider.dart';
import '../services/localization_service.dart';
import '../theme/app_theme.dart';
import '../widgets/liquid_glass.dart';

class LanguageScreen extends StatefulWidget {
  final String? initialLanguage;
  final ValueChanged<String>? onChanged;

  const LanguageScreen({
    super.key,
    this.initialLanguage,
    this.onChanged,
  });

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _selectLanguage(AppLanguage language) async {
    await LocaleScope.of(context).setLanguage(language);
    widget.onChanged?.call(language.code);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);
    final selectedCode = LocaleScope.of(context).currentLanguage.code;
    final q = _query.trim().toLowerCase();

    final filtered = LocalizationService.supportedLanguages.where((lang) {
      if (q.isEmpty) return true;
      return lang.nativeName.toLowerCase().contains(q) ||
          lang.englishName.toLowerCase().contains(q) ||
          lang.code.toLowerCase().contains(q);
    }).toList();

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
                        icon: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 19,
                          color: c.ink,
                        ),
                        tooltip: l10n.commonBack,
                        onPressed: () => Navigator.pop(context, selectedCode),
                      ),
                      Expanded(
                        child: Text(
                          l10n.languageTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.3,
                            color: c.ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 32),
                children: [
                  Text(
                    l10n.languageHeading,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.4,
                      color: c.ink,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.languageSubtitle,
                    style: TextStyle(
                      fontSize: 13.5,
                      color: c.inkMuted,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    height: 42,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: c.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: c.border),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search_rounded, size: 18, color: c.inkMuted),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged: (v) => setState(() => _query = v),
                            style: TextStyle(fontSize: 14, color: c.ink),
                            decoration: InputDecoration(
                              hintText: l10n.languageSearchHint,
                              hintStyle:
                                  TextStyle(fontSize: 14, color: c.inkMuted),
                              border: InputBorder.none,
                              isDense: true,
                            ),
                          ),
                        ),
                        if (_query.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                            child: Icon(
                              Icons.cancel_rounded,
                              size: 17,
                              color: c.inkDim,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (filtered.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Center(
                        child: Text(
                          l10n.languageNoResults,
                          style: TextStyle(fontSize: 14, color: c.inkMuted),
                        ),
                      ),
                    )
                  else
                    Container(
                      decoration: BoxDecoration(
                        color: c.surface,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: c.border),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          for (var i = 0; i < filtered.length; i++) ...[
                            if (i > 0)
                              Divider(
                                height: 1,
                                thickness: 1,
                                indent: 16,
                                endIndent: 16,
                                color: c.border,
                              ),
                            _LanguageRow(
                              language: filtered[i],
                              selected: selectedCode == filtered[i].code,
                              onTap: () => _selectLanguage(filtered[i]),
                            ),
                          ],
                        ],
                      ),
                    ),
                  const SizedBox(height: 14),
                  Text(
                    l10n.languageSavedNote,
                    style: TextStyle(
                      fontSize: 12,
                      color: c.inkDim,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageRow extends StatelessWidget {
  final AppLanguage language;
  final bool selected;
  final VoidCallback onTap;

  const _LanguageRow({
    required this.language,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Material(
      color: selected ? c.accentSoft : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          child: Row(
            children: [
              Text(
                language.flag,
                style: const TextStyle(fontSize: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      language.nativeName,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight:
                            selected ? FontWeight.w600 : FontWeight.w500,
                        color: selected ? c.accent : c.ink,
                      ),
                    ),
                    if (language.englishName != language.nativeName) ...[
                      const SizedBox(height: 2),
                      Text(
                        language.englishName,
                        style: TextStyle(
                          fontSize: 12,
                          color: c.inkMuted,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              AnimatedOpacity(
                opacity: selected ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 160),
                child: Icon(
                  Icons.check_rounded,
                  size: 20,
                  color: c.accent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
