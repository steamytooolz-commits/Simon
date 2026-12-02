import 'package:flutter/material.dart';

import '../db/life_repository.dart';
import '../models/life.dart';
import '../theme.dart';
import '../widgets/stat_bar.dart';
import 'create_screen.dart';
import 'life_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final LifeRepository _repository = LifeRepository();

  Life? _active;
  int _legacy = 0;
  int _lives = 0;
  List<Life> _graves = const [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final active = await _repository.loadActive();
    final legacy = await _repository.legacyPoints();
    final lives = await _repository.livesLived();
    final graves = await _repository.loadGraveyard();
    if (!mounted) return;
    setState(() {
      _active = active;
      _legacy = legacy;
      _lives = lives;
      _graves = graves;
      _loading = false;
    });
  }

  Future<void> _openLife(Life life) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LifeScreen(life: life, repository: _repository),
      ),
    );
    if (!mounted) return;
    _load();
  }

  Future<void> _newLife() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CreateScreen(
          repository: _repository,
          legacyPoints: _legacy,
        ),
      ),
    );
    if (!mounted) return;
    _load();
  }

  void _openGraveyard() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.7,
          maxChildSize: 0.92,
          builder: (_, controller) {
            return _GraveyardSheet(lives: _graves, controller: controller);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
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
          child: _loading
              ? const Center(
                  child: CircularProgressIndicator(color: AppColors.gold),
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(22, 34, 22, 28),
                  children: [
                    const Text(
                      'LIFESPAN',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 8,
                        color: AppColors.text,
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Every choice writes a year.',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.muted,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Row(
                      children: [
                        Pill(
                          text: '$_legacy legacy points',
                          icon: Icons.auto_awesome,
                          color: AppColors.lilac,
                        ),
                        const SizedBox(width: 8),
                        Pill(
                          text: '$_lives lives lived',
                          icon: Icons.hourglass_bottom,
                          color: AppColors.mint,
                        ),
                      ],
                    ),
                    const SizedBox(height: 26),
                    if (_active != null) ...[
                      _ContinueCard(
                          life: _active!, onOpen: () => _openLife(_active!)),
                      const SizedBox(height: 14),
                    ] else
                      _IntroCard(onStart: _newLife),
                    const SizedBox(height: 14),
                    _MenuTile(
                      icon: Icons.favorite,
                      color: AppColors.coral,
                      title: 'The graveyard',
                      subtitle: _graves.isEmpty
                          ? 'No lives have ended yet.'
                          : '${_graves.length} finished lives to remember.',
                      onTap: _graves.isEmpty ? null : _openGraveyard,
                    ),
                    const SizedBox(height: 10),
                    _MenuTile(
                      icon: Icons.auto_awesome,
                      color: AppColors.lilac,
                      title: 'Legacy',
                      subtitle:
                          'Spend points from past lives on a better start.',
                      onTap: _newLife,
                    ),
                    const SizedBox(height: 28),
                    Center(
                      child: TextButton.icon(
                        onPressed: _active != null ? _newLife : null,
                        icon: const Icon(Icons.restart_alt, size: 18),
                        label: const Text('Abandon this life and start over'),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Center(
                      child: Text(
                        'Offline save - SQLite on your device',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.muted,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _ContinueCard extends StatelessWidget {
  final Life life;
  final VoidCallback onOpen;

  const _ContinueCard({required this.life, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: panelDecoration(border: AppColors.gold.withOpacity(0.4)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.gold, Color(0xFF9A6A22)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    '${life.age}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 20,
                      color: Color(0xFF1A1206),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'YOUR LIFE, IN PROGRESS',
                      style: TextStyle(
                        fontSize: 10,
                        letterSpacing: 1.4,
                        color: AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      life.name,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '${life.stageLabel} - ${life.year}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                life.moneyLabel,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.mint,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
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
                  label: 'Happy',
                  value: life.happiness,
                  color: AppColors.gold,
                  icon: Icons.sentiment_satisfied_alt,
                  compact: true,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatBar(
                  label: 'Smarts',
                  value: life.smarts,
                  color: AppColors.sky,
                  icon: Icons.school,
                  compact: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onOpen,
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text('CONTINUE AS ${life.name.toUpperCase()}'),
            ),
          ),
        ],
      ),
    );
  }
}

class _IntroCard extends StatelessWidget {
  final VoidCallback onStart;

  const _IntroCard({required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: panelDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'A blank biography',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          const Text(
            'You will be born, grow up, choose a path, fall in love, take '
            'risks, and die. Every year asks something of you. No two lives '
            'land the same way.',
            style: TextStyle(
              fontSize: 13,
              height: 1.55,
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onStart,
              icon: const Icon(Icons.add),
              label: const Text('START A NEW LIFE'),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _MenuTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onTap == null ? 0.5 : 1,
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: panelDecoration(),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.muted),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GraveyardSheet extends StatelessWidget {
  final List<Life> lives;
  final ScrollController controller;

  const _GraveyardSheet({required this.lives, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'The graveyard',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          const Text(
            'Every life you have finished.',
            style: TextStyle(fontSize: 12, color: AppColors.muted),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: ListView.separated(
              controller: controller,
              itemCount: lives.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final life = lives[index];
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: panelDecoration(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              life.name,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Text(
                            '${life.age} years',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.gold,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${life.birthYear} - ${life.year} - died of '
                        '${life.causeOfDeath.isEmpty ? 'unknown causes' : life.causeOfDeath}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Pill(text: 'Score ${life.lifeScore}', color: AppColors.sky),
                          const SizedBox(width: 6),
                          Pill(text: life.moneyLabel, color: AppColors.mint),
                          if (life.children.isNotEmpty) ...[
                            const SizedBox(width: 6),
                            Pill(
                              text:
                                  '${life.children.length} child${life.children.length == 1 ? '' : 'ren'}',
                              color: AppColors.coral,
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
