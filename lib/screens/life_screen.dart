import 'package:flutter/material.dart';

import '../data/careers.dart';
import '../db/life_repository.dart';
import '../engine/life_engine.dart';
import '../models/event.dart';
import '../models/life.dart';
import '../theme.dart';
import '../widgets/stat_bar.dart';
import 'death_screen.dart';
import 'sheets.dart';

class LifeScreen extends StatefulWidget {
  final Life life;
  final LifeRepository repository;

  const LifeScreen({
    super.key,
    required this.life,
    required this.repository,
  });

  @override
  State<LifeScreen> createState() => _LifeScreenState();
}

class _LifeScreenState extends State<LifeScreen> {
  late final Life _life = widget.life;
  late final LifeEngine _engine = LifeEngine(_life);
  final ScrollController _scroll = ScrollController();

  bool _finishing = false;

  void _save() {
    widget.repository.save(_life);
  }

  void _refresh() {
    if (!mounted) return;
    setState(() {});
    _save();
  }

  void _ageUp() {
    if (_engine.pendingEvent != null || !_life.alive) return;
    setState(() {
      _engine.advance();
    });
    _save();
    if (!_life.alive) {
      _finish();
    }
  }

  void _choose(int index) {
    final result = _engine.choose(index);
    setState(() {});
    _save();
    if (result.died) {
      _finish();
    }
  }

  Future<void> _finish() async {
    if (_finishing) return;
    _finishing = true;
    await widget.repository.save(_life, active: false);
    await widget.repository.addLegacy(_life.legacyEarned);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => DeathScreen(
          life: _life,
          repository: widget.repository,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final career = careerById(_life.jobId);
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF101826), AppColors.bg],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _Header(life: _life, careerTitle: career?.rankFor(_life.jobLevel)),
              Expanded(
                child: ListView(
                  controller: _scroll,
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  children: [
                    _statGrid(),
                    const SizedBox(height: 16),
                    _tags(career),
                    const SizedBox(height: 18),
                    if (_engine.pendingEvent != null)
                      _EventCard(
                        event: _engine.pendingEvent!,
                        onChoose: _choose,
                      )
                    else
                      _yearCard(),
                    const SizedBox(height: 22),
                    const Text(
                      'THE STORY SO FAR',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.8,
                        fontWeight: FontWeight.w700,
                        color: AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: 10),
                    for (final entry in _life.journal.take(40))
                      _JournalRow(entry: entry),
                  ],
                ),
              ),
              _bottomBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statGrid() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: panelDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: StatBar(
                  label: 'Health',
                  value: _life.health,
                  color: AppColors.mint,
                  icon: Icons.favorite,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: StatBar(
                  label: 'Happiness',
                  value: _life.happiness,
                  color: AppColors.gold,
                  icon: Icons.sentiment_satisfied_alt,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: StatBar(
                  label: 'Smarts',
                  value: _life.smarts,
                  color: AppColors.sky,
                  icon: Icons.psychology,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: StatBar(
                  label: 'Looks',
                  value: _life.looks,
                  color: AppColors.lilac,
                  icon: Icons.auto_awesome,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _miniStat('Fame', _life.fame, AppColors.gold),
              _miniStat('Karma', _life.karma, AppColors.mint),
              _miniStat('Friends', _life.friends, AppColors.sky),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniStat(String label, int value, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(
            '$value',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 10, color: AppColors.muted),
          ),
        ],
      ),
    );
  }

  Widget _tags(Career? career) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        if (_life.prisonYears > 0)
          Pill(
            text: 'Prison - ${_life.prisonYears}y left',
            color: AppColors.coral,
            icon: Icons.lock,
          ),
        if (career != null && !_life.retired)
          Pill(
            text: career.rankFor(_life.jobLevel),
            color: AppColors.sky,
            icon: Icons.work_outline,
          ),
        if (_life.retired)
          Pill(
            text: 'Retired',
            color: AppColors.muted,
            icon: Icons.beach_access,
          ),
        if (_life.degree != null)
          Pill(
            text: _life.degree!,
            color: AppColors.lilac,
            icon: Icons.school,
          ),
        if (_life.studyingFor != null)
          Pill(
            text: 'Studying ${_life.studyingFor!} - ${_life.studyYearsLeft}y',
            color: AppColors.lilac,
            icon: Icons.menu_book,
          ),
        if (_life.partner != null)
          Pill(
            text: _life.married
                ? 'Married to ${_life.partner}'
                : 'Seeing ${_life.partner}',
            color: AppColors.coral,
            icon: Icons.favorite,
          ),
        if (_life.children.isNotEmpty)
          Pill(
            text:
                '${_life.children.length} child${_life.children.length == 1 ? '' : 'ren'}',
            color: AppColors.mint,
            icon: Icons.child_care,
          ),
      ],
    );
  }

  Widget _yearCard() {
    final nextAge = _life.age + 1;
    final hint = _life.prisonYears > 0
        ? 'Another year inside. Keep your head down.'
        : _life.age < 6
            ? 'A small person with a whole life ahead.'
            : _life.age < 18
                ? 'School, friends, and the slow discovery of who you are.'
                : _life.age < 65
                    ? 'Work, love, money, and everything in between.'
                    : 'The years get shorter and stranger.';

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: panelDecoration(border: AppColors.gold.withOpacity(0.3)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _life.alive ? 'Ready for year $nextAge?' : 'The end.',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            hint,
            style: const TextStyle(
              fontSize: 13,
              height: 1.5,
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: 14),
          const Row(
            children: [
              Icon(Icons.touch_app_outlined, size: 14, color: AppColors.muted),
              SizedBox(width: 6),
              Text(
                'Use the actions below, then age up.',
                style: TextStyle(fontSize: 11, color: AppColors.muted),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _bottomBar() {
    final hasEvent = _engine.pendingEvent != null;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.stroke)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: hasEvent || !_life.alive ? null : _ageUp,
              icon: const Icon(Icons.fast_forward_rounded),
              label: Text(
                hasEvent ? 'MAKE A CHOICE FIRST' : 'AGE UP TO ${_life.age + 1}',
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _action(Icons.bolt_outlined, 'Actions', () {
                openActionsSheet(context, _engine, _refresh);
              }),
              _action(Icons.work_outline, 'Career', () {
                openCareerSheet(context, _engine, _refresh);
              }),
              _action(Icons.people_outline, 'People', () {
                openPeopleSheet(context, _engine, _refresh);
              }),
              _action(Icons.local_police_outlined, 'Risks', () {
                openRiskSheet(context, _engine, _refresh);
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _action(IconData icon, String label, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            children: [
              Icon(icon, size: 19, color: AppColors.muted),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 10,
                  color: AppColors.muted,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final Life life;
  final String? careerTitle;

  const _Header({required this.life, this.careerTitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.stroke)),
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.gold, Color(0xFF8A5C18)],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${life.age}',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1206),
                    height: 1,
                  ),
                ),
                const Text(
                  'YEARS',
                  style: TextStyle(
                    fontSize: 7,
                    letterSpacing: 1,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF3A2A0C),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  life.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${life.stageLabel} - ${life.year}'
                  '${careerTitle == null ? '' : ' - $careerTitle'}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                life.moneyLabel,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppColors.mint,
                ),
              ),
              const Text(
                'net worth',
                style: TextStyle(fontSize: 9, color: AppColors.muted),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  final GameEvent event;
  final void Function(int index) onChoose;

  const _EventCard({required this.event, required this.onChoose});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: panelDecoration(border: AppColors.gold.withOpacity(0.55)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_stories_outlined,
                  size: 15, color: AppColors.gold),
              const SizedBox(width: 6),
              Text(
                event.category.toUpperCase(),
                style: const TextStyle(
                  fontSize: 10,
                  letterSpacing: 1.6,
                  fontWeight: FontWeight.w700,
                  color: AppColors.gold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            event.title,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            event.body,
            style: const TextStyle(
              fontSize: 13,
              height: 1.55,
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < event.choices.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => onChoose(i),
                  style: OutlinedButton.styleFrom(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                  child: Text(
                    event.choices[i].label,
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _JournalRow extends StatelessWidget {
  final JournalEntry entry;

  const _JournalRow({required this.entry});

  Color get _color {
    switch (entry.kind) {
      case 'event':
        return AppColors.gold;
      case 'money':
        return AppColors.mint;
      case 'love':
      case 'crime':
      case 'death':
        return AppColors.coral;
      case 'milestone':
        return AppColors.sky;
      default:
        return AppColors.muted;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            padding: const EdgeInsets.symmetric(vertical: 3),
            decoration: BoxDecoration(
              color: _color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '${entry.age}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: _color,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              entry.text,
              style: const TextStyle(
                fontSize: 12.5,
                height: 1.5,
                color: AppColors.text,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
