import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../data/data.dart';
import '../models/models.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Set<int> _liked = {};

  @override
  Widget build(BuildContext context) {
    final isMd = Bp.md(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _hero(context, isMd),
        _stats(isMd),
        _featured(context, isMd),
        _cta(context, isMd),
      ],
    );
  }

  Widget _hero(BuildContext context, bool isMd) {
    final h = MediaQuery.of(context).size.height * 0.88;
    return SizedBox(
      height: h < 540 ? 540 : h,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const NetImage(
              'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=1600&h=900&fit=crop&auto=format'),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  AppColors.primary.withValues(alpha: 0.9),
                  AppColors.primary.withValues(alpha: 0.6),
                  Colors.transparent,
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Pane(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ЛАСКАВО ПРОСИМО',
                      style: AppFonts.lato(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.accent,
                          letterSpacing: 4.2)),
                  const SizedBox(height: 16),
                  RichText(
                    text: TextSpan(
                      style: AppFonts.playfair(
                          fontSize: isMd ? 72 : 48,
                          fontWeight: FontWeight.w900,
                          color: AppColors.primaryForeground,
                          height: 1.0),
                      children: [
                        const TextSpan(text: 'Смак,\n'),
                        TextSpan(
                            text: 'який надихає',
                            style: AppFonts.playfair(
                                fontSize: isMd ? 72 : 48,
                                fontWeight: FontWeight.w900,
                                color: AppColors.accent,
                                height: 1.0)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 448),
                    child: Text(
                        "Подорож крізь кухні світу — від вишуканих рецептів Середземномор'я до секретів азійської кулінарії.",
                        style: AppFonts.lato(
                            fontSize: 18,
                            height: 1.6,
                            color: AppColors.primaryForeground
                                .withValues(alpha: 0.8))),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _SolidBtn(
                        label: 'Переглянути меню',
                        trailingArrow: true,
                        onTap: () => context.go('/menu'),
                      ),
                      const SizedBox(width: 16),
                      _OutlineBtn(
                        label: 'Рецепти',
                        onTap: () => context.go('/recipes'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stats(bool isMd) {
    final stats = [
      ['240+', 'Унікальних страв', Icons.restaurant_menu],
      ['18', 'Досвідчених шефів', Icons.star_border],
      ['32', 'Країн кухні', Icons.local_fire_department_outlined],
      ['50к+', 'Задоволених гостей', Icons.schedule],
    ];
    final perRow = isMd ? 4 : 2;
    return Container(
      color: AppColors.primary,
      child: Pane(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            for (int r = 0; r < stats.length / perRow; r++)
              Row(
                children: [
                  for (int c = 0; c < perRow; c++)
                    if (r * perRow + c < stats.length)
                      Expanded(
                        child: _statCell(
                          stats[r * perRow + c][0] as String,
                          stats[r * perRow + c][1] as String,
                          stats[r * perRow + c][2] as IconData,
                          isLast: c == perRow - 1,
                        ),
                      ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _statCell(String value, String label, IconData icon,
      {required bool isLast}) {
    return Container(
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                right: BorderSide(color: Colors.white.withValues(alpha: 0.1))),
      ),
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      child: Column(
        children: [
          Icon(icon, size: 20, color: AppColors.accent),
          const SizedBox(height: 8),
          Text(value,
              style: AppFonts.playfair(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primaryForeground)),
          const SizedBox(height: 4),
          Text(label.toUpperCase(),
              textAlign: TextAlign.center,
              style: AppFonts.lato(
                  fontSize: 12,
                  letterSpacing: 2,
                  color: AppColors.primaryForeground.withValues(alpha: 0.5))),
        ],
      ),
    );
  }

  Widget _featured(BuildContext context, bool isMd) {
    return Pane(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Expanded(
                  child: SectionHeading(
                      'Наші фаворити', 'Страви, які полюбляють')),
              if (isMd)
                _LinkArrow(
                    label: 'Всі страви', onTap: () => context.go('/menu')),
            ],
          ),
          const SizedBox(height: 48),
          GridAuto(
            columns: isMd ? 3 : 1,
            gap: 24,
            children: featured.map((d) => _featuredCard(context, d)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _featuredCard(BuildContext context, FeaturedDish dish) {
    final liked = _liked.contains(dish.id);
    return HoverCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 208,
            child: Stack(
              fit: StackFit.expand,
              children: [
                NetImage(dish.img),
                Positioned(
                  top: 12,
                  right: 12,
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: liked
                            ? AppColors.accent
                            : AppColors.card.withValues(alpha: 0.8),
                      ),
                      child: Center(
                        child: Text(liked ? '♥' : '♡',
                            style: TextStyle(
                                fontSize: 18,
                                color: liked
                                    ? AppColors.accentForeground
                                    : AppColors.foreground)),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: TagBadge(dish.category.toUpperCase(),
                      bg: AppColors.primary.withValues(alpha: 0.9),
                      fg: AppColors.primaryForeground),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    StarRating(dish.rating, size: 14),
                    const SizedBox(width: 4),
                    Text('· ${dish.origin}',
                        style: AppFonts.lato(
                            fontSize: 12,
                            color: AppColors.mutedForeground)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(dish.name,
                    style: AppFonts.playfair(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: AppColors.primary)),
                const SizedBox(height: 8),
                Text(dish.desc,
                    style: AppFonts.lato(
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.mutedForeground)),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.schedule,
                            size: 14, color: AppColors.mutedForeground),
                        const SizedBox(width: 4),
                        Text(dish.time,
                            style: AppFonts.lato(
                                fontSize: 12,
                                color: AppColors.mutedForeground)),
                      ],
                    ),
                    InkWell(
                      onTap: () => context.go('/recipes'),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('РЕЦЕПТ',
                              style: AppFonts.lato(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1,
                                  color: AppColors.accent)),
                          const SizedBox(width: 4),
                          const Icon(Icons.arrow_forward,
                              size: 12, color: AppColors.accent),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _cta(BuildContext context, bool isMd) {
    return SizedBox(
      child: Stack(
        children: [
          Positioned.fill(
            child: NetImage(
                'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=1400&h=600&fit=crop&auto=format'),
          ),
          Positioned.fill(
            child: Container(color: AppColors.primary.withValues(alpha: 0.8)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 96),
            child: Pane(
              child: Column(
                children: [
                  Text('НАВЧАЙТЕСЯ У КРАЩИХ',
                      textAlign: TextAlign.center,
                      style: AppFonts.lato(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 4.2,
                          color: AppColors.accent)),
                  const SizedBox(height: 16),
                  Text('Майстер-класи щосуботи',
                      textAlign: TextAlign.center,
                      style: AppFonts.playfair(
                          fontSize: isMd ? 48 : 36,
                          fontWeight: FontWeight.w900,
                          color: AppColors.primaryForeground)),
                  const SizedBox(height: 24),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 576),
                    child: Text(
                        'Навчіться готувати справжні страви разом із нашими шеф-кухарями. Маленькі групи, живе навчання.',
                        textAlign: TextAlign.center,
                        style: AppFonts.lato(
                            fontSize: 16,
                            height: 1.5,
                            color: AppColors.primaryForeground
                                .withValues(alpha: 0.7))),
                  ),
                  const SizedBox(height: 32),
                  _SolidBtn(
                    label: 'Записатися',
                    trailingArrow: true,
                    big: true,
                    onTap: () => context.go('/contact'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}



class _SolidBtn extends StatefulWidget {
  final String label;
  final bool trailingArrow, big;
  final VoidCallback onTap;
  const _SolidBtn(
      {required this.label,
      required this.onTap,
      this.trailingArrow = false,
      this.big = false});
  @override
  State<_SolidBtn> createState() => _SolidBtnState();
}

class _SolidBtnState extends State<_SolidBtn> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(
              horizontal: widget.big ? 32 : 28,
              vertical: widget.big ? 16 : 14),
          color: _h
              ? AppColors.accent.withValues(alpha: 0.9)
              : AppColors.accent,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(widget.label.toUpperCase(),
                  style: AppFonts.lato(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                      color: AppColors.accentForeground)),
              if (widget.trailingArrow) ...[
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward,
                    size: 16, color: AppColors.accentForeground),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _OutlineBtn extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _OutlineBtn({required this.label, required this.onTap});
  @override
  State<_OutlineBtn> createState() => _OutlineBtnState();
}

class _OutlineBtnState extends State<_OutlineBtn> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          decoration: BoxDecoration(
            color: _h
                ? AppColors.primaryForeground.withValues(alpha: 0.1)
                : Colors.transparent,
            border: Border.all(
                color: AppColors.primaryForeground.withValues(alpha: 0.6),
                width: 2),
          ),
          child: Text(widget.label.toUpperCase(),
              style: AppFonts.lato(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                  color: AppColors.primaryForeground)),
        ),
      ),
    );
  }
}

class _LinkArrow extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _LinkArrow({required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label.toUpperCase(),
              style: AppFonts.lato(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                  color: AppColors.accent)),
          const SizedBox(width: 4),
          const Icon(Icons.arrow_forward, size: 16, color: AppColors.accent),
        ],
      ),
    );
  }
}
