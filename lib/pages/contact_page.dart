import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../data/data.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});
  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _scrollKey = GlobalKey();
  String name = '', email = '', phone = '', topic = '', message = '';
  bool sent = false;
  final Map<String, String?> errors = {};

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (sent) return _successView();

    final isLg = Bp.lg(context);
    return Pane(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        key: _scrollKey,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("ЗВ'ЯЗОК",
              style: AppFonts.lato(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 3,
                  color: AppColors.accent)),
          const SizedBox(height: 8),
          Text('Контакти',
              style: AppFonts.playfair(
                  fontSize: 48,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary)),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 576),
            child: Text(
                'Бронюйте столик, записуйтеся на майстер-клас або просто напишіть нам — ми завжди раді відповісти.',
                style: AppFonts.lato(
                    fontSize: 16,
                    height: 1.5,
                    color: AppColors.mutedForeground)),
          ),
          const SizedBox(height: 48),
          isLg
              ? IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: _formCard()),
                      const SizedBox(width: 32),
                      Expanded(flex: 2, child: _infoColumn()),
                    ],
                  ),
                )
              : Column(
                  children: [
                    _formCard(),
                    const SizedBox(height: 32),
                    _infoColumn(),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _successView() {
    return Pane(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 384),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle_outline,
                  size: 64, color: AppColors.accent),
              const SizedBox(height: 24),
              Text('Дякуємо за звернення!',
                  textAlign: TextAlign.center,
                  style: AppFonts.playfair(
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      color: AppColors.primary)),
              const SizedBox(height: 16),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 384),
                child: Text(
                    "Ваше повідомлення отримано. Ми зв'яжемося з вами протягом 24 годин.",
                    textAlign: TextAlign.center,
                    style: AppFonts.lato(
                        fontSize: 16,
                        height: 1.5,
                        color: AppColors.mutedForeground)),
              ),
              const SizedBox(height: 32),
              _PrimaryBtn(label: 'Надіслати ще одне', onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }

  Widget _formCard() {
    final isSm = Bp.sm(context);
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
      ),
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Написати нам',
              style: AppFonts.playfair(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary)),
          const SizedBox(height: 20),
          _twoCol(
            isSm,
            _field(
              label: "Ім'я *",
              hint: "Ваше ім'я",
              ctrl: _nameCtrl,
              errorKey: 'name',
              onChanged: (v) => _onChange('name', v, (x) => name = x),
            ),
            _field(
              label: 'Email *',
              hint: 'email@example.com',
              ctrl: _emailCtrl,
              errorKey: 'email',
              onChanged: (v) => _onChange('email', v, (x) => email = x),
            ),
          ),
          const SizedBox(height: 20),
          _twoCol(
            isSm,
            _field(
              label: 'Телефон',
              hint: '+38 (0XX) XXX-XX-XX',
              ctrl: _phoneCtrl,
              errorKey: null,
              onChanged: (v) => phone = v,
            ),
            _topicField(),
          ),
          const SizedBox(height: 20),
          _field(
            label: 'Повідомлення *',
            hint: 'Напишіть ваше повідомлення або питання...',
            ctrl: _msgCtrl,
            errorKey: 'message',
            maxLines: 5,
            onChanged: (v) => _onChange('message', v, (x) => message = x),
          ),
          const SizedBox(height: 20),
          _SubmitBtn(onTap: () {}),
        ],
      ),
    );
  }

  void _onChange(String key, String v, void Function(String) set) {
    set(v);
    if (errors.containsKey(key)) setState(() => errors.remove(key));
  }

  Widget _twoCol(bool isSm, Widget a, Widget b) {
    if (isSm) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: a),
          const SizedBox(width: 16),
          Expanded(child: b),
        ],
      );
    }
    return Column(
      children: [a, const SizedBox(height: 20), b],
    );
  }

  Widget _label(String t) => Text(t.toUpperCase(),
      style: AppFonts.lato(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 1,
          color: AppColors.mutedForeground));

  Widget _field({
    required String label,
    required String hint,
    required TextEditingController ctrl,
    required String? errorKey,
    int maxLines = 1,
    required ValueChanged<String> onChanged,
  }) {
    final hasError = errorKey != null && errors[errorKey] != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label(label),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: AppColors.secondary,
            border: Border.all(
                color: hasError ? AppColors.red600 : AppColors.border),
          ),
          child: TextField(
            controller: ctrl,
            onChanged: onChanged,
            maxLines: maxLines,
            style: AppFonts.lato(
                fontSize: 14, color: AppColors.foreground),
            decoration: InputDecoration(
              isDense: true,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              border: InputBorder.none,
              hintText: hint,
              hintStyle: AppFonts.lato(
                  fontSize: 14, color: AppColors.mutedForeground),
            ),
          ),
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(errors[errorKey]!,
                style: AppFonts.lato(
                    fontSize: 12, color: AppColors.red600)),
          ),
      ],
    );
  }

  Widget _topicField() {
    final hasError = errors['topic'] != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('Тема *'),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: AppColors.secondary,
            border: Border.all(
                color: hasError ? AppColors.red600 : AppColors.border),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: topic.isEmpty ? null : topic,
              hint: Text('Оберіть тему...',
                  style: AppFonts.lato(
                      fontSize: 14, color: AppColors.mutedForeground)),
              icon: const Icon(Icons.keyboard_arrow_down,
                  color: AppColors.mutedForeground),
              dropdownColor: AppColors.card,
              style: AppFonts.lato(
                  fontSize: 14, color: AppColors.foreground),
              items: contactTopics
                  .map((t) =>
                      DropdownMenuItem(value: t, child: Text(t)))
                  .toList(),
              onChanged: (v) {},
            ),
          ),
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(errors['topic']!,
                style: AppFonts.lato(
                    fontSize: 12, color: AppColors.red600)),
          ),
      ],
    );
  }

  Widget _infoColumn() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.card,
            border: Border.all(color: AppColors.border),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Інформація',
                  style: AppFonts.playfair(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: AppColors.primary)),
              const SizedBox(height: 20),
              _infoRow(Icons.location_on_outlined, 'Адреса',
                  'вул. Хрещатик, 14, Київ'),
              const SizedBox(height: 16),
              _infoRow(Icons.phone_outlined, 'Телефон',
                  '+38 (044) 123-45-67'),
              const SizedBox(height: 16),
              _infoRow(
                  Icons.mail_outline, 'Email', 'info@lacucina.ua'),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.card,
            border: Border.all(color: AppColors.border),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.schedule,
                      size: 20, color: AppColors.accent),
                  const SizedBox(width: 8),
                  Text('Графік роботи',
                      style: AppFonts.playfair(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: AppColors.primary)),
                ],
              ),
              const SizedBox(height: 16),
              for (int i = 0; i < schedules.length; i++)
                Container(
                  padding: EdgeInsets.only(
                      bottom: i == schedules.length - 1 ? 0 : 12,
                      top: i == 0 ? 0 : 0),
                  margin: EdgeInsets.only(
                      bottom: i == schedules.length - 1 ? 0 : 12),
                  decoration: BoxDecoration(
                    border: i == schedules.length - 1
                        ? null
                        : const Border(
                            bottom: BorderSide(color: AppColors.border)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(schedules[i]['day']!,
                          style: AppFonts.lato(
                              fontSize: 14,
                              color: AppColors.mutedForeground)),
                      Text(schedules[i]['hours']!,
                          style: AppFonts.lato(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.foreground)),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          color: AppColors.primary,
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Майстер-класи',
                  style: AppFonts.playfair(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: AppColors.primaryForeground)),
              const SizedBox(height: 8),
              Text(
                  'Щосуботи о 10:00 — практичні заняття з нашими шефами. Групи до 8 осіб.',
                  style: AppFonts.lato(
                      fontSize: 14,
                      height: 1.6,
                      color: AppColors.primaryForeground
                          .withValues(alpha: 0.7))),
              const SizedBox(height: 16),
              _AccentBtn(
                label: 'Записатися',
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _infoRow(IconData icon, String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, size: 20, color: AppColors.accent),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: AppFonts.lato(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.foreground)),
            const SizedBox(height: 2),
            Text(value,
                style: AppFonts.lato(
                    fontSize: 14, color: AppColors.mutedForeground)),
          ],
        ),
      ],
    );
  }
}

class _SubmitBtn extends StatefulWidget {
  final VoidCallback onTap;
  const _SubmitBtn({required this.onTap});
  @override
  State<_SubmitBtn> createState() => _SubmitBtnState();
}

class _SubmitBtnState extends State<_SubmitBtn> {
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
          color: _h ? AppColors.primary : AppColors.accent,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.send, size: 16, color: AppColors.accentForeground),
              const SizedBox(width: 8),
              Text('НАДІСЛАТИ ПОВІДОМЛЕННЯ',
                  style: AppFonts.lato(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                      color: AppColors.accentForeground)),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrimaryBtn extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _PrimaryBtn({required this.label, required this.onTap});
  @override
  State<_PrimaryBtn> createState() => _PrimaryBtnState();
}

class _PrimaryBtnState extends State<_PrimaryBtn> {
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
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
          color: _h
              ? AppColors.primary.withValues(alpha: 0.9)
              : AppColors.primary,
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

class _AccentBtn extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _AccentBtn({required this.label, required this.onTap});
  @override
  State<_AccentBtn> createState() => _AccentBtnState();
}

class _AccentBtnState extends State<_AccentBtn> {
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
              ? AppColors.accent.withValues(alpha: 0.9)
              : AppColors.accent,
          child: Text(widget.label.toUpperCase(),
              style: AppFonts.lato(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                  color: AppColors.accentForeground)),
        ),
      ),
    );
  }
}
