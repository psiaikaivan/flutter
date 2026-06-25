import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../data/data.dart';
import '../models/models.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});
  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final String _active = 'Всі';
  final Set<int> _favs = {};
  final Set<int> _added = {};

  List<MenuDish> get _filtered =>
      _active == 'Всі' ? dishes : dishes.where((d) => d.cat == _active).toList();

  @override
  Widget build(BuildContext context) {
    final cols = Bp.lg(context)
        ? 3
        : Bp.sm(context)
            ? 2
            : 1;
    return Pane(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('НАШ ВИБІР',
              style: AppFonts.lato(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 3,
                  color: AppColors.accent)),
          const SizedBox(height: 8),
          Text('Меню ресторану',
              style: AppFonts.playfair(
                  fontSize: 48,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary)),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 576),
            child: Text(
                "Кожна страва — це результат ретельного підбору інгредієнтів і любові до кулінарного мистецтва.",
                style: AppFonts.lato(
                    fontSize: 16,
                    height: 1.5,
                    color: AppColors.mutedForeground)),
          ),
          const SizedBox(height: 48),
          _CategoryFilter(
            categories: menuCategories,
            active: _active,
            onSelect: (c) {},
          ),
          const SizedBox(height: 40),
          GridAuto(
            columns: cols,
            gap: 24,
            children: _filtered.map(_dishCard).toList(),
          ),
        ],
      ),
    );
  }

  Widget _dishCard(MenuDish dish) {
    final fav = _favs.contains(dish.id);
    final added = _added.contains(dish.id);
    return HoverCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 192,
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
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.card.withValues(alpha: 0.8),
                      ),
                      child: Icon(
                        fav ? Icons.favorite : Icons.favorite_border,
                        size: 16,
                        color: fav
                            ? AppColors.accent
                            : AppColors.mutedForeground,
                      ),
                    ),
                  ),
                ),
                if (dish.spicy)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: TagBadge('Гостро',
                        bg: AppColors.red600,
                        fg: AppColors.white,
                        letterSpacing: 0,
                        leading: const Icon(Icons.local_fire_department,
                            size: 10, color: AppColors.white)),
                  ),
                if (dish.veg && !dish.spicy)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: TagBadge('🌱 Вег',
                        bg: AppColors.green600,
                        fg: AppColors.white,
                        letterSpacing: 0),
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(dish.cat.toUpperCase(),
                          overflow: TextOverflow.ellipsis,
                          style: AppFonts.lato(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 2,
                              color: AppColors.mutedForeground)),
                    ),
                    StarRating(dish.rating, size: 12),
                  ],
                ),
                const SizedBox(height: 4),
                Text(dish.name,
                    style: AppFonts.playfair(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: AppColors.primary)),
                const SizedBox(height: 4),
                Text(dish.desc,
                    style: AppFonts.lato(
                        fontSize: 12,
                        height: 1.6,
                        color: AppColors.mutedForeground)),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${dish.price} ₴',
                            style: AppFonts.playfair(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: AppColors.primary)),
                        const SizedBox(height: 2),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.schedule,
                                size: 10,
                                color: AppColors.mutedForeground),
                            const SizedBox(width: 4),
                            Text(dish.time,
                                style: AppFonts.lato(
                                    fontSize: 10,
                                    color: AppColors.mutedForeground)),
                          ],
                        ),
                      ],
                    ),
                    _OrderButton(
                      added: added,
                      onTap: () {},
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
}

class _CategoryFilter extends StatelessWidget {
  final List<String> categories;
  final String active;
  final ValueChanged<String> onSelect;
  const _CategoryFilter(
      {required this.categories,
      required this.active,
      required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: categories
          .map((c) => _CatChip(
                label: c,
                active: c == active,
                onTap: () => onSelect(c),
              ))
          .toList(),
    );
  }
}

class _CatChip extends StatefulWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _CatChip(
      {required this.label, required this.active, required this.onTap});
  @override
  State<_CatChip> createState() => _CatChipState();
}

class _CatChipState extends State<_CatChip> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    Color bg, fg, border;
    if (widget.active) {
      bg = AppColors.primary;
      fg = AppColors.primaryForeground;
      border = AppColors.primary;
    } else {
      bg = AppColors.card;
      fg = _h ? AppColors.primary : AppColors.mutedForeground;
      border = _h ? AppColors.primary : AppColors.border;
    }
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          decoration: BoxDecoration(
            color: bg,
            border: Border.all(color: border),
          ),
          child: Text(widget.label.toUpperCase(),
              style: AppFonts.lato(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                  color: fg)),
        ),
      ),
    );
  }
}

class _OrderButton extends StatefulWidget {
  final bool added;
  final VoidCallback onTap;
  const _OrderButton({required this.added, required this.onTap});
  @override
  State<_OrderButton> createState() => _OrderButtonState();
}

class _OrderButtonState extends State<_OrderButton> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    final bg = widget.added
        ? AppColors.green600
        : (_h ? AppColors.primary : AppColors.accent);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          color: bg,
          child: Text(widget.added ? '✓ Додано' : 'Замовити',
              style: AppFonts.lato(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                  color: widget.added
                      ? AppColors.white
                      : AppColors.accentForeground)),
        ),
      ),
    );
  }
}
