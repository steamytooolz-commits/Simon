import 'package:flutter/material.dart';

import '../data/careers.dart';
import '../db/life_repository.dart';
import '../models/life.dart';
import '../theme.dart';
import '../widgets/stat_bar.dart';
import 'create_screen.dart';
import 'home_screen.dart';

class DeathScreen extends StatefulWidget {
  final Life life;
  final LifeRepository repository;

  const DeathScreen({
    super.key,
    required this.life,
    required this.repository,
  });

  @override
  State<DeathScreen> createState() => _DeathScreenState();
}

class _DeathScreenState extends State<DeathScreen> {
  int _legacy = 0;

  @override
  void initState() {
    super.initState();
    _loadLegacy();
  }

  Future<void> _loadLegacy() async {
    final legacy = await widget.repository.legacyPoints();
    if (!mounted) return;
    setState(() => _legacy = legacy);
  }

  Future<void> _again() async {
    await Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => CreateScreen(
          repository: widget.repository,
          legacyPoints: _legacy,
        ),
      ),
    );
  }

  void _home() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final life = widget.life;
    final career = careerById(life.jobId);
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A1218), AppColors.bg],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 34, 22, 30),
            children: [
              const Text(
                'OBITUARY',
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 4,
                  fontWeight: FontWeight.w700,
                  color: AppColors.coral,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                life.name,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${life.birthYear} - ${life.year}  -  ${life.age} years',
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.muted,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.all(18),
                decoration:
                    panelDecoration(border: AppColors.coral.withOpacity(0.4)),
                child: Text(
                  '${life.name} died at ${life.age} of '
                  '${life.causeOfDeath.isEmpty ? 'unknown causes' : life.causeOfDeath}.\n\n'
                  '${_epitaph(life)}',
                  style: const TextStyle(
                    fontSize: 13.5,
                    height: 1.65,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: _ScoreCard(
                      label: 'LIFE SCORE',
                      value: '${life.lifeScore}',
                      color: AppColors.gold,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ScoreCard(
                      label: 'LEGACY EARNED',
                      value: '+${life.legacyEarned}',
                      color: AppColors.lilac,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: panelDecoration(),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: StatBar(
                            label: 'Health',
                            value: life.health,
                            color: AppColors.mint,
                            icon: Icons.favorite,
                            compact: true,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: StatBar(
                            label: 'Happiness',
                            value: life.happiness,
                            color: AppColors.gold,
                            icon: Icons.sentiment_satisfied_alt,
                            compact: true,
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
                            value: life.smarts,
                            color: AppColors.sky,
                            icon: Icons.psychology,
                            compact: true,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: StatBar(
                            label: 'Looks',
                            value: life.looks,
                            color: AppColors.lilac,
                            icon: Icons.auto_awesome,
                            compact: true,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  Pill(
                    text: life.moneyLabel,
                    color: AppColors.mint,
                    icon: Icons.account_balance_wallet,
                  ),
                  Pill(
                    text: career?.rankFor(life.jobLevel) ?? 'Never worked',
                    color: AppColors.sky,
                    icon: Icons.work_outline,
                  ),
                  if (life.degree != null)
                    Pill(
                      text: life.degree!,
                      color: AppColors.lilac,
                      icon: Icons.school,
                    ),
                  if (life.married)
                    Pill(
                      text: 'Married to ${life.partner}',
                      color: AppColors.coral,
                      icon: Icons.favorite,
                    ),
                  if (life.children.isNotEmpty)
                    Pill(
                      text:
                          '${life.children.length} child${life.children.length == 1 ? '' : 'ren'}',
                      color: AppColors.mint,
                      icon: Icons.child_care,
                    ),
                  Pill(
                    text: 'Fame ${life.fame}',
                    color: AppColors.gold,
                    icon: Icons.star_outline,
                  ),
                  if (life.crimes > 0)
                    Pill(
                      text: '${life.crimes} crime${life.crimes == 1 ? '' : 's'}',
                      color: AppColors.coral,
                      icon: Icons.gavel,
                    ),
                ],
              ),
              const SizedBox(height: 26),
              FilledButton(
                onPressed: _again,
                child: Text('LIVE ANOTHER LIFE  -  $_legacy POINTS'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _home,
                child: const Text('Back to the shelf'),
              ),
              const SizedBox(height: 16),
              const Center(
                child: Text(
                  'This life is saved to your graveyard.',
                  style: TextStyle(fontSize: 11, color: AppColors.muted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _epitaph(Life life) {
    if (life.age < 18) {
      return 'A life that barely began. The people who loved them carry the '
          'rest of the story.';
    }
    if (life.children.isNotEmpty && life.money > 100000) {
      return 'They built something that outlasted them: a family, a fortune, '
          'and a name people will say for a while yet.';
    }
    if (life.children.isNotEmpty) {
      return 'They are survived by their children, which is the only kind of '
          'immortality anyone has ever really managed.';
    }
    if (life.fame > 50) {
      return 'The world knew their name. Whether it knew them is another '
          'question.';
    }
    if (life.karma > 70) {
      return 'They were kind in a way that cost them, and people remember it.';
    }
    if (life.karma < 30) {
      return 'They left a trail of damage behind them and called it survival.';
    }
    if (life.money < 0) {
      return 'They died in debt, having spent everything on living.';
    }
    return 'An ordinary life, which is to say: an extraordinary number of '
        'small, unrepeatable days.';
  }
}

class _ScoreCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _ScoreCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
      decoration: panelDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 9,
              letterSpacing: 1.4,
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
