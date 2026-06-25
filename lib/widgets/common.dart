import 'package:flutter/material.dart';
import '../theme.dart';

class Bp {
  static bool md(BuildContext c) => MediaQuery.of(c).size.width >= 768;
  static bool sm(BuildContext c) => MediaQuery.of(c).size.width >= 640;
  static bool lg(BuildContext c) => MediaQuery.of(c).size.width >= 1024;
}

const double maxW6xl = 1152;
const double maxW5xl = 1024;

class Pane extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  final EdgeInsets padding;
  const Pane({
    super.key,
    required this.child,
    this.maxWidth = maxW6xl,
    this.padding = const EdgeInsets.symmetric(horizontal: 24),
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

class NetImage extends StatelessWidget {
  final String url;
  final BoxFit fit;
  final Alignment alignment;
  const NetImage(this.url,
      {super.key, this.fit = BoxFit.cover, this.alignment = Alignment.center});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: fit,
      alignment: alignment,
      loadingBuilder: (ctx, child, progress) {
        if (progress == null) return child;
        return Container(color: AppColors.muted);
      },
      errorBuilder: (ctx, err, st) => Container(
        color: AppColors.muted,
        child: const Center(
          child: Icon(Icons.restaurant_menu,
              color: AppColors.mutedForeground, size: 40),
        ),
      ),
    );
  }
}

class StarRating extends StatelessWidget {
  final double rating;
  final double size;
  const StarRating(this.rating, {super.key, this.size = 14});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star, size: size, color: AppColors.accent),
        const SizedBox(width: 4),
        Text(rating.toString(),
            style: AppFonts.lato(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.accent)),
      ],
    );
  }
}

class TagBadge extends StatelessWidget {
  final String text;
  final Color bg, fg;
  final double fontSize;
  final double letterSpacing;
  final FontWeight weight;
  final EdgeInsets padding;
  final Widget? leading;
  const TagBadge(
    this.text, {
    super.key,
    required this.bg,
    required this.fg,
    this.fontSize = 10,
    this.letterSpacing = 1.5,
    this.weight = FontWeight.w700,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      color: bg,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 4)],
          Text(text,
              style: AppFonts.lato(
                  fontSize: fontSize,
                  fontWeight: weight,
                  color: fg,
                  letterSpacing: letterSpacing)),
        ],
      ),
    );
  }
}

class SectionHeading extends StatelessWidget {
  final String eyebrow, title;
  final double titleSize;
  const SectionHeading(this.eyebrow, this.title, {super.key, this.titleSize = 40});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(eyebrow.toUpperCase(),
            style: AppFonts.lato(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.accent,
                letterSpacing: 3)),
        const SizedBox(height: 8),
        Text(title,
            style: AppFonts.playfair(
                fontSize: titleSize,
                fontWeight: FontWeight.w900,
                color: AppColors.primary)),
      ],
    );
  }
}

class GridAuto extends StatelessWidget {
  final int columns;
  final double gap;
  final List<Widget> children;
  const GridAuto(
      {super.key,
      required this.columns,
      required this.gap,
      required this.children});

  @override
  Widget build(BuildContext context) {
    if (columns == 1) {
      return Column(
        children: [
          for (int i = 0; i < children.length; i++) ...[
            children[i],
            if (i != children.length - 1) SizedBox(height: gap),
          ],
        ],
      );
    }
    final rows = <Widget>[];
    for (int i = 0; i < children.length; i += columns) {
      final rowItems = <Widget>[];
      for (int c = 0; c < columns; c++) {
        if (i + c < children.length) {
          rowItems.add(Expanded(child: children[i + c]));
        } else {
          rowItems.add(const Expanded(child: SizedBox()));
        }
        if (c != columns - 1) rowItems.add(SizedBox(width: gap));
      }
      rows.add(IntrinsicHeight(
          child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: rowItems)));
      if (i + columns < children.length) rows.add(SizedBox(height: gap));
    }
    return Column(children: rows);
  }
}

class HoverCard extends StatefulWidget {
  final Widget child;
  const HoverCard({super.key, required this.child});
  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: AppColors.card,
          border: Border.all(color: AppColors.border),
          boxShadow: _hover
              ? [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.10),
                      blurRadius: 15,
                      offset: const Offset(0, 10))
                ]
              : [],
        ),
        clipBehavior: Clip.antiAlias,
        child: widget.child,
      ),
    );
  }
}
