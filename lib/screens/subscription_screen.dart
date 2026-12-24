import 'package:material_ui/material_ui.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_theme.dart';
import '../widgets/json_editor_logo.dart';
import '../widgets/liquid_glass.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = AppLocalizations.of(context);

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
                      Text(
                        l10n.subTitle,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.3,
                          color: c.ink,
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
                  // PRO Hero Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [c.heroStart, c.heroEnd],
                      ),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: c.heroBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const JsonEditorLogo(size: 40),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: c.accent,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: const Text(
                                'PRO',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.6,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.subHeroTitle,
                          style: TextStyle(
                            fontSize: 22,
                            height: 1.2,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.5,
                            color: c.ink,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.subHeroSubtitle,
                          style: TextStyle(
                            fontSize: 13.5,
                            height: 1.45,
                            color: c.heroSub,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Benefits section
                  Text(
                    l10n.subIncludedUpper,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.8,
                      color: c.inkMuted,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      color: c.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: c.border),
                    ),
                    child: Column(
                      children: [
                        _BenefitRow(
                          icon: Icons.edit_note_rounded,
                          title: l10n.subBenefit1Title,
                          subtitle: l10n.subBenefit1Subtitle,
                        ),
                        Divider(
                          height: 1,
                          thickness: 1,
                          indent: 62,
                          endIndent: 16,
                          color: c.border,
                        ),
                        _BenefitRow(
                          icon: Icons.account_tree_outlined,
                          title: l10n.subBenefit2Title,
                          subtitle: l10n.subBenefit2Subtitle,
                        ),
                        Divider(
                          height: 1,
                          thickness: 1,
                          indent: 62,
                          endIndent: 16,
                          color: c.border,
                        ),
                        _BenefitRow(
                          icon: Icons.verified_outlined,
                          title: l10n.subBenefit3Title,
                          subtitle: l10n.subBenefit3Subtitle,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Honest billing status notice
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: c.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: c.border),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: c.accentSoft,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.info_outline_rounded,
                            size: 19,
                            color: c.accent,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.subBillingTitle,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: c.ink,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                l10n.subBillingSubtitle,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  height: 1.45,
                                  color: c.inkMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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

class _BenefitRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _BenefitRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: c.accentSoft,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 19, color: c.accent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: c.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12.5,
                    color: c.inkMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
