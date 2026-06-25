import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../data/data.dart';
import '../models/models.dart';

class RecipesPage extends StatefulWidget {
  const RecipesPage({super.key});
  @override
  State<RecipesPage> createState() => _RecipesPageState();
}

class _RecipesPageState extends State<RecipesPage> {
  int? _expanded;
  final Set<int> _saved = {};

  @override
  Widget build(BuildContext context) {
    final isMd = Bp.md(context);
    return Pane(
      maxWidth: maxW5xl,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('КУЛІНАРНА КНИГА',
              style: AppFonts.lato(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 3,
                  color: AppColors.accent)),
          const SizedBox(height: 8),
          Text('Перевірені рецепти',
              style: AppFonts.playfair(
                  fontSize: 48,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary)),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 576),
            child: Text(
                'Покрокові рецепти від наших шеф-кухарів з детальними інструкціями і порадами.',
                style: AppFonts.lato(
                    fontSize: 16,
                    height: 1.5,
                    color: AppColors.mutedForeground)),
          ),
          const SizedBox(height: 48),
          for (int i = 0; i < recipes.length; i++) ...[
            _recipeCard(recipes[i], isMd),
            if (i != recipes.length - 1) const SizedBox(height: 24),
          ],
        ],
      ),
    );
  }

  Widget _recipeCard(Recipe r, bool isMd) {
    final expanded = _expanded == r.id;
    final saved = _saved.contains(r.id);

    final imageBlock = SizedBox(
      height: isMd ? null : 224,
      child: Stack(
        fit: StackFit.expand,
        children: [
          NetImage(r.img),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  AppColors.primary.withValues(alpha: 0.5),
                  Colors.transparent
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 12,
            left: 12,
            child: Wrap(
              spacing: 4,
              runSpacing: 4,
              children: r.tags
                  .map((t) => TagBadge(t,
                      bg: AppColors.accent.withValues(alpha: 0.9),
                      fg: AppColors.accentForeground,
                      letterSpacing: 0))
                  .toList(),
            ),
          ),
        ],
      ),
    );

    final infoBlock = Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(r.country,
                        style: AppFonts.lato(
                            fontSize: 12,
                            letterSpacing: 2,
                            color: AppColors.mutedForeground)),
                    const SizedBox(height: 4),
                    Text(r.name,
                        style: AppFonts.playfair(
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                            color: AppColors.primary)),
                    const SizedBox(height: 4),
                    RichText(
                      text: TextSpan(
                        style: AppFonts.lato(
                            fontSize: 14,
                            color: AppColors.mutedForeground),
                        children: [
                          const TextSpan(text: 'Автор: '),
                          TextSpan(
                              text: r.author,
                              style: AppFonts.lato(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.mutedForeground)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color:
                        saved ? AppColors.primary : AppColors.card,
                    border: Border.all(
                        color: saved
                            ? AppColors.primary
                            : AppColors.border),
                  ),
                  child: Icon(Icons.menu_book,
                      size: 16,
                      color: saved
                          ? AppColors.primaryForeground
                          : AppColors.mutedForeground),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _metaItem(Icons.schedule, r.time),
              _metaItem(Icons.people_outline, '${r.servings} порцій'),
              _metaItem(Icons.star, r.rating.toString(), filled: true),
              _difficultyBadge(r.difficulty),
            ],
          ),
          const SizedBox(height: 20),
          _ExpandButton(
            expanded: expanded,
            onTap: () {},
          ),
        ],
      ),
    );

    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (isMd)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(flex: 1, child: imageBlock),
                  Expanded(flex: 2, child: infoBlock),
                ],
              ),
            )
          else
            Column(children: [imageBlock, infoBlock]),
          if (expanded) _expandedContent(r, isMd),
        ],
      ),
    );
  }

  Widget _metaItem(IconData icon, String text, {bool filled = false}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.accent),
        const SizedBox(width: 6),
        Text(text,
            style: AppFonts.lato(
                fontSize: 14, color: AppColors.mutedForeground)),
      ],
    );
  }

  Widget _difficultyBadge(String d) {
    Color bg, fg;
    if (d == 'Легкий') {
      bg = AppColors.green100;
      fg = AppColors.green700;
    } else if (d == 'Середній') {
      bg = AppColors.amber100;
      fg = AppColors.amber700;
    } else {
      bg = AppColors.red100;
      fg = AppColors.red700;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      color: bg,
      child: Text(d,
          style: AppFonts.lato(
              fontSize: 12, fontWeight: FontWeight.w700, color: fg)),
    );
  }

  Widget _expandedContent(Recipe r, bool isMd) {
    final ingredients = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Інгредієнти',
            style: AppFonts.playfair(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: AppColors.primary)),
        const SizedBox(height: 16),
        ...r.ingredients.map((ing) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle, color: AppColors.accent),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(ing,
                        style: AppFonts.lato(
                            fontSize: 14, color: AppColors.foreground)),
                  ),
                ],
              ),
            )),
      ],
    );

    final steps = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Приготування',
            style: AppFonts.playfair(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: AppColors.primary)),
        const SizedBox(height: 16),
        for (int i = 0; i < r.steps.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: AppColors.primary),
                  alignment: Alignment.center,
                  child: Text('${i + 1}',
                      style: AppFonts.playfair(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          color: AppColors.primaryForeground)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(r.steps[i],
                      style: AppFonts.lato(
                          fontSize: 14,
                          height: 1.6,
                          color: AppColors.foreground)),
                ),
              ],
            ),
          ),
      ],
    );

    return Container(
      decoration: BoxDecoration(
        color: AppColors.secondary.withValues(alpha: 0.3),
        border: const Border(top: BorderSide(color: AppColors.border)),
      ),
      padding: const EdgeInsets.all(24),
      child: isMd
          ? IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: ingredients),
                  const SizedBox(width: 32),
                  Expanded(child: steps),
                ],
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ingredients,
                const SizedBox(height: 32),
                steps,
              ],
            ),
    );
  }
}

class _ExpandButton extends StatefulWidget {
  final bool expanded;
  final VoidCallback onTap;
  const _ExpandButton({required this.expanded, required this.onTap});
  @override
  State<_ExpandButton> createState() => _ExpandButtonState();
}

class _ExpandButtonState extends State<_ExpandButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          color: _h
              ? AppColors.primary.withValues(alpha: 0.9)
              : AppColors.primary,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                  widget.expanded
                      ? 'СХОВАТИ РЕЦЕПТ'
                      : 'ПЕРЕГЛЯНУТИ РЕЦЕПТ',
                  style: AppFonts.lato(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                      color: AppColors.primaryForeground)),
              const SizedBox(width: 8),
              Icon(
                  widget.expanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  size: 16,
                  color: AppColors.primaryForeground),
            ],
          ),
        ),
      ),
    );
  }
}
