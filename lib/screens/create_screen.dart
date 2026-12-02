import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/activities.dart';
import '../data/names.dart';
import '../db/life_repository.dart';
import '../models/life.dart';
import '../theme.dart';
import '../widgets/stat_bar.dart';
import 'life_screen.dart';

class CreateScreen extends StatefulWidget {
  final LifeRepository repository;
  final int legacyPoints;

  const CreateScreen({
    super.key,
    required this.repository,
    required this.legacyPoints,
  });

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final math.Random _rng = math.Random();
  final TextEditingController _nameController = TextEditingController();
  final Set<String> _perks = <String>{};

  String _gender = 'female';
  bool _starting = false;

  @override
  void initState() {
    super.initState();
    _nameController.text = randomFullName(_gender, _rng);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  int get _perkCost {
    var total = 0;
    for (final perk in kPerks) {
      if (_perks.contains(perk.id)) total += perk.cost;
    }
    return total;
  }

  void _reroll() {
    setState(() {
      _nameController.text = randomFullName(_gender, _rng);
    });
  }

  void _togglePerk(Perk perk) {
    setState(() {
      if (_perks.contains(perk.id)) {
        _perks.remove(perk.id);
      } else if (_perkCost + perk.cost <= widget.legacyPoints) {
        _perks.add(perk.id);
      }
    });
  }

  Future<void> _begin() async {
    if (_starting) return;
    final name = _nameController.text.trim().isEmpty
        ? 'Unnamed'
        : _nameController.text.trim();

    var health = 90;
    var happiness = 75;
    var smarts = 50;
    var looks = 50;
    var money = 0;

    for (final perk in kPerks) {
      if (!_perks.contains(perk.id)) continue;
      health += perk.health;
      happiness += perk.happiness;
      smarts += perk.smarts;
      looks += perk.looks;
      money += perk.money;
    }

    final life = Life(
      name: name,
      gender: _gender,
      birthYear: DateTime.now().year,
      health: health,
      happiness: happiness,
      smarts: smarts,
      looks: looks,
      money: money,
      karma: 50,
    );
    life.clampStats();
    life.addLog('You are born. Your parents name you $name.', kind: 'milestone');

    setState(() => _starting = true);
    await widget.repository.clearActive();
    if (_perkCost > 0) {
      await widget.repository.spendLegacy(_perkCost);
    }
    await widget.repository.save(life);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => LifeScreen(life: life, repository: widget.repository),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'A new life',
          style: TextStyle(fontSize: 16, letterSpacing: 1.5),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(22, 8, 22, 32),
          children: [
            const Text(
              'Who are you\nthis time?',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                height: 1.15,
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _nameController,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Name',
                      hintText: 'Give them a name',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton.filledTonal(
                  onPressed: _reroll,
                  icon: const Icon(Icons.casino_outlined),
                  tooltip: 'Random name',
                ),
              ],
            ),
            const SizedBox(height: 22),
            const _SectionLabel('Gender'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: [
                for (final option in const [
                  ['female', 'Woman'],
                  ['male', 'Man'],
                  ['nonbinary', 'Non-binary'],
                ])
                  ChoiceChip(
                    label: Text(option[1]),
                    selected: _gender == option[0],
                    onSelected: (_) => setState(() => _gender = option[0]),
                    selectedColor: AppColors.gold.withOpacity(0.2),
                    labelStyle: TextStyle(
                      color: _gender == option[0]
                          ? AppColors.gold
                          : AppColors.text,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 26),
            Row(
              children: [
                const _SectionLabel('Legacy perks'),
                const Spacer(),
                Pill(
                  text:
                      '${widget.legacyPoints - _perkCost} of ${widget.legacyPoints} points',
                  color: AppColors.lilac,
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              'Earned by the people you have already lived. Spend them to make '
              'the next start a little kinder.',
              style: TextStyle(
                fontSize: 12,
                height: 1.5,
                color: AppColors.muted,
              ),
            ),
            const SizedBox(height: 14),
            if (widget.legacyPoints == 0)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: panelDecoration(),
                child: const Text(
                  'No legacy points yet. Live a life to the end and you will '
                  'leave some behind for the next one.',
                  style: TextStyle(fontSize: 12, color: AppColors.muted),
                ),
              )
            else
              for (final perk in kPerks)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _PerkTile(
                    perk: perk,
                    selected: _perks.contains(perk.id),
                    affordable: _perks.contains(perk.id) ||
                        _perkCost + perk.cost <= widget.legacyPoints,
                    onTap: () => _togglePerk(perk),
                  ),
                ),
            const SizedBox(height: 26),
            FilledButton(
              onPressed: _starting ? null : _begin,
              child: Text(_starting ? 'BEGINNING...' : 'BEGIN THIS LIFE'),
            ),
            const SizedBox(height: 10),
            const Center(
              child: Text(
                'You cannot choose your family, your looks, or your luck.\n'
                'You can only choose what you do next.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  height: 1.6,
                  color: AppColors.muted,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;

  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        fontSize: 11,
        letterSpacing: 1.6,
        fontWeight: FontWeight.w700,
        color: AppColors.muted,
      ),
    );
  }
}

class _PerkTile extends StatelessWidget {
  final Perk perk;
  final bool selected;
  final bool affordable;
  final VoidCallback onTap;

  const _PerkTile({
    required this.perk,
    required this.selected,
    required this.affordable,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.gold : AppColors.stroke;
    return Opacity(
      opacity: affordable ? 1 : 0.45,
      child: InkWell(
        onTap: affordable ? onTap : null,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: color),
          ),
          child: Row(
            children: [
              Icon(
                selected ? Icons.check_circle : Icons.radio_button_unchecked,
                color: selected ? AppColors.gold : AppColors.muted,
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      perk.title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      perk.description,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Pill(text: '${perk.cost}', color: AppColors.lilac),
            ],
          ),
        ),
      ),
    );
  }
}
