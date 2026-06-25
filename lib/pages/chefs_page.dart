import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../data/data.dart';
import '../models/models.dart';

class ChefsPage extends StatefulWidget {
  const ChefsPage({super.key});
  @override
  State<ChefsPage> createState() => _ChefsPageState();
}

class _ChefsPageState extends State<ChefsPage> {
  int? _selected;

  @override
  Widget build(BuildContext context) {
    final cols = Bp.lg(context)
        ? 3
        : Bp.sm(context)
            ? 2
            : 1;
    final isMd = Bp.md(context);
    Chef? sel;
    for (final c in chefs) {
      if (c.id == _selected) sel = c;
    }

    return Pane(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('КОМАНДА',
              style: AppFonts.lato(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 3,
                  color: AppColors.accent)),
          const SizedBox(height: 8),
          Text('Наші шеф-кухарі',
              style: AppFonts.playfair(
                  fontSize: 48,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary)),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 576),
            child: Text(
                'За кожною стравою — роки навчання, пристрасть та безліч годин на кухні. Знайомтеся з тими, хто творить смак.',
                style: AppFonts.lato(
                    fontSize: 16,
                    height: 1.5,
                    color: AppColors.mutedForeground)),
          ),
          const SizedBox(height: 48),
          GridAuto(
            columns: cols,
            gap: 24,
            children: chefs.map(_chefCard).toList(),
          ),
          if (sel != null) ...[
            const SizedBox(height: 40),
            _detailPanel(sel, isMd),
          ],
        ],
      ),
    );
  }

  Widget _chefCard(Chef c) {
    final selected = _selected == c.id;
    return HoverCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 256,
            child: Stack(
              fit: StackFit.expand,
              children: [
                NetImage(c.img, alignment: Alignment.topCenter),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        AppColors.primary.withValues(alpha: 0.8),
                        Colors.transparent,
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.5, 1.0],
                    ),
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: List.generate(
                            c.stars,
                            (i) => const Padding(
                                  padding: EdgeInsets.only(right: 2),
                                  child: Icon(Icons.star,
                                      size: 14, color: AppColors.accent),
                                )),
                      ),
                      const SizedBox(height: 2),
                      Text(c.name,
                          style: AppFonts.playfair(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: AppColors.white,
                              height: 1.1)),
                      const SizedBox(height: 2),
                      Text(c.title,
                          style: AppFonts.lato(
                              fontSize: 12,
                              color: AppColors.white.withValues(alpha: 0.7))),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _iconText(Icons.public, c.origin),
                    Text('·',
                        style: AppFonts.lato(
                            fontSize: 12, color: AppColors.border)),
                    _iconText(
                        Icons.emoji_events_outlined, '${c.years} років досвіду'),
                  ],
                ),
                const SizedBox(height: 12),
                Text(c.bio,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.lato(
                        fontSize: 12,
                        height: 1.6,
                        color: AppColors.mutedForeground)),
                const SizedBox(height: 16),
                _DetailToggle(
                  selected: selected,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconText(IconData icon, String t) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.accent),
        const SizedBox(width: 6),
        Text(t,
            style: AppFonts.lato(
                fontSize: 12, color: AppColors.mutedForeground)),
      ],
    );
  }

  Widget _detailPanel(Chef chef, bool isMd) {
    final left = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(chef.specialty.toUpperCase(),
            style: AppFonts.lato(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 2.4,
                color: AppColors.accent)),
        const SizedBox(height: 4),
        Text(chef.name,
            style: AppFonts.playfair(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                color: AppColors.primary)),
        const SizedBox(height: 8),
        Text(chef.bio,
            style: AppFonts.lato(
                fontSize: 14,
                height: 1.6,
                color: AppColors.mutedForeground)),
        const SizedBox(height: 24),
        Text('ДОСЯГНЕННЯ',
            style: AppFonts.lato(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 2,
                color: AppColors.mutedForeground)),
        const SizedBox(height: 12),
        ...chef.achievements.map((a) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  const Icon(Icons.emoji_events_outlined,
                      size: 16, color: AppColors.accent),
                  const SizedBox(width: 8),
                  Expanded(
                      child: Text(a,
                          style: AppFonts.lato(
                              fontSize: 14,
                              color: AppColors.foreground))),
                ],
              ),
            )),
      ],
    );

    final right = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('ФІРМОВІ СТРАВИ',
            style: AppFonts.lato(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 2,
                color: AppColors.mutedForeground)),
        const SizedBox(height: 12),
        ...chef.dishes.map((d) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration:
                    BoxDecoration(border: Border.all(color: AppColors.border)),
                child: Text(d,
                    style: AppFonts.lato(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.foreground)),
              ),
            )),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: AppColors.secondary,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('СПЕЦІАЛІЗАЦІЯ',
                  style: AppFonts.lato(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                      color: AppColors.mutedForeground)),
              const SizedBox(height: 4),
              Text(chef.specialty,
                  style: AppFonts.lato(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.foreground)),
              const SizedBox(height: 4),
              Text('${chef.years} років кулінарного досвіду',
                  style: AppFonts.lato(
                      fontSize: 12, color: AppColors.mutedForeground)),
            ],
          ),
        ),
      ],
    );

    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
      ),
      padding: const EdgeInsets.all(32),
      child: isMd
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: left),
                const SizedBox(width: 32),
                Expanded(child: right),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                left,
                const SizedBox(height: 32),
                right,
              ],
            ),
    );
  }
}

class _DetailToggle extends StatefulWidget {
  final bool selected;
  final VoidCallback onTap;
  const _DetailToggle({required this.selected, required this.onTap});
  @override
  State<_DetailToggle> createState() => _DetailToggleState();
}

class _DetailToggleState extends State<_DetailToggle> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    final color = _h ? AppColors.primary : AppColors.accent;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(widget.selected ? 'СХОВАТИ' : 'ДЕТАЛЬНІШЕ',
                style: AppFonts.lato(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                    color: color)),
            const SizedBox(width: 4),
            AnimatedRotation(
              turns: widget.selected ? 0.25 : 0,
              duration: const Duration(milliseconds: 200),
              child: Icon(Icons.chevron_right, size: 14, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
