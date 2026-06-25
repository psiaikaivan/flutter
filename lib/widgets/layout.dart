import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme.dart';
import '../widgets/common.dart';

class NavItem {
  final String path, label;
  const NavItem(this.path, this.label);
}

const navLinks = <NavItem>[
  NavItem('/', 'Головна'),
  NavItem('/menu', 'Меню'),
  NavItem('/recipes', 'Рецепти'),
  NavItem('/chefs', 'Шеф-кухарі'),
  NavItem('/contact', 'Контакти'),
];

class Layout extends StatefulWidget {
  final Widget child;
  const Layout({super.key, required this.child});
  @override
  State<Layout> createState() => _LayoutState();
}

class _LayoutState extends State<Layout> {
  bool _mobileOpen = false;

  String get _loc => GoRouterState.of(context).uri.path;

  bool _isActive(String path) {
    if (path == '/') return _loc == '/';
    return _loc == path || _loc.startsWith('$path/');
  }

  @override
  Widget build(BuildContext context) {
    final isMd = Bp.md(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _header(isMd),
            widget.child,
            _footer(isMd),
          ],
        ),
      ),
    );
  }

  Widget _header(bool isMd) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(bottom: BorderSide(color: AppColors.border)),
        boxShadow: [
          BoxShadow(color: Color(0x14000000), blurRadius: 4, offset: Offset(0, 2))
        ],
      ),
      child: Column(
        children: [
          Pane(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () => context.go('/'),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.restaurant_outlined,
                          size: 28, color: AppColors.accent),
                      const SizedBox(width: 8),
                      Text('La Cucina',
                          style: AppFonts.playfairSC(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                              letterSpacing: -0.5)),
                    ],
                  ),
                ),
                if (isMd)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: navLinks
                        .map((l) => _navLink(l, _isActive(l.path)))
                        .toList(),
                  )
                else
                  IconButton(
                    onPressed: () => setState(() => _mobileOpen = !_mobileOpen),
                    icon: Icon(_mobileOpen ? Icons.close : Icons.menu,
                        color: AppColors.primary),
                  ),
              ],
            ),
          ),
          if (!isMd && _mobileOpen) _mobileMenu(),
        ],
      ),
    );
  }

  Widget _navLink(NavItem l, bool active) {
    return _HoverNav(
      label: l.label,
      active: active,
      onTap: () => context.go(l.path),
    );
  }

  Widget _mobileMenu() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
      child: Column(
        children: [
          for (int i = 0; i < navLinks.length; i++)
            InkWell(
              onTap: () {
                setState(() => _mobileOpen = false);
                context.go(navLinks[i].path);
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  border: i == navLinks.length - 1
                      ? null
                      : const Border(bottom: BorderSide(color: AppColors.border)),
                ),
                child: Text(navLinks[i].label.toUpperCase(),
                    style: AppFonts.lato(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                        color: _isActive(navLinks[i].path)
                            ? AppColors.primary
                            : AppColors.mutedForeground)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _footer(bool isMd) {
    final columns = [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.restaurant_outlined,
                  size: 20, color: AppColors.accent),
              const SizedBox(width: 8),
              Text('La Cucina',
                  style: AppFonts.playfairSC(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryForeground)),
            ],
          ),
          const SizedBox(height: 16),
          Text('Мистецтво кухні — це мова любові, яку розуміють всі.',
              style: AppFonts.lato(
                  fontSize: 14,
                  height: 1.6,
                  color: AppColors.primaryForeground.withValues(alpha: 0.7))),
        ],
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('НАВІГАЦІЯ',
              style: AppFonts.lato(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                  color: AppColors.accent)),
          const SizedBox(height: 16),
          ...navLinks.map((l) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  onTap: () => context.go(l.path),
                  child: Text(l.label,
                      style: AppFonts.lato(
                          fontSize: 14,
                          color:
                              AppColors.primaryForeground.withValues(alpha: 0.7))),
                ),
              )),
        ],
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('КОНТАКТИ',
              style: AppFonts.lato(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                  color: AppColors.accent)),
          const SizedBox(height: 16),
          _footerLine('вул. Шевченка 14, Київ'),
          _footerLine('+38 (044) 123-45-67'),
          _footerLine('info@lacucina.ua'),
        ],
      ),
    ];

    return Container(
      color: AppColors.primary,
      child: Column(
        children: [
          Pane(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
            child: isMd
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: columns[0]),
                      const SizedBox(width: 32),
                      Expanded(child: columns[1]),
                      const SizedBox(width: 32),
                      Expanded(child: columns[2]),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      columns[0],
                      const SizedBox(height: 32),
                      columns[1],
                      const SizedBox(height: 32),
                      columns[2],
                    ],
                  ),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border(
                  top: BorderSide(color: Colors.white.withValues(alpha: 0.1))),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
            width: double.infinity,
            child: Text('© 2026 La Cucina. Всі права захищені.',
                textAlign: TextAlign.center,
                style: AppFonts.lato(
                    fontSize: 12,
                    color: AppColors.primaryForeground.withValues(alpha: 0.4))),
          ),
        ],
      ),
    );
  }

  Widget _footerLine(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Text(t,
            style: AppFonts.lato(
                fontSize: 14,
                color: AppColors.primaryForeground.withValues(alpha: 0.7))),
      );
}

class _HoverNav extends StatefulWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _HoverNav(
      {required this.label, required this.active, required this.onTap});
  @override
  State<_HoverNav> createState() => _HoverNavState();
}

class _HoverNavState extends State<_HoverNav> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    Color textColor;
    Color borderColor;
    if (widget.active) {
      textColor = AppColors.primary;
      borderColor = AppColors.accent;
    } else if (_hover) {
      textColor = AppColors.primary;
      borderColor = AppColors.border;
    } else {
      textColor = AppColors.mutedForeground;
      borderColor = Colors.transparent;
    }
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            border:
                Border(bottom: BorderSide(color: borderColor, width: 2)),
          ),
          child: Text(widget.label.toUpperCase(),
              style: AppFonts.lato(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                  color: textColor)),
        ),
      ),
    );
  }
}
