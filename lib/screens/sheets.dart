import 'package:flutter/material.dart';

import '../data/activities.dart';
import '../data/careers.dart';
import '../engine/life_engine.dart';
import '../models/life.dart';
import '../theme.dart';
import '../widgets/stat_bar.dart';

void _say(BuildContext context, List<String> lines) {
  final text = lines.isEmpty ? 'Nothing happens.' : lines.join(' ');
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(text, style: const TextStyle(fontSize: 13)),
        duration: const Duration(seconds: 4),
      ),
    );
}

Future<void> _openSheet(
  BuildContext context, {
  required String title,
  required String subtitle,
  required List<Widget> children,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) {
      return SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(ctx).size.height * 0.82,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.muted,
                  ),
                ),
                const SizedBox(height: 16),
                ...children,
              ],
            ),
          ),
        ),
      );
    },
  );
}

Widget _rowTile({
  required IconData icon,
  required Color color,
  required String title,
  required String subtitle,
  String? trailing,
  bool enabled = true,
  VoidCallback? onTap,
}) {
  return Opacity(
    opacity: enabled ? 1 : 0.4,
    child: Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: panelDecoration(),
      child: ListTile(
        onTap: enabled ? onTap : null,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        leading: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(icon, size: 19, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 11.5, color: AppColors.muted),
        ),
        trailing: trailing == null
            ? null
            : Text(
                trailing,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: AppColors.gold,
                ),
              ),
      ),
    ),
  );
}

Future<void> openActionsSheet(
  BuildContext context,
  LifeEngine engine,
  VoidCallback onChanged,
) {
  final life = engine.life;
  final available = kActivities.where((a) => a.availableFor(life)).toList();

  return _openSheet(
    context,
    title: 'Actions',
    subtitle: 'One of each per year. Choose carefully.',
    children: [
      for (final activity in available)
        _rowTile(
          icon: _activityIcon(activity.id),
          color: _activityColor(activity.id),
          title: activity.title,
          subtitle: activity.description,
          trailing: life.usedActions.contains(activity.id) ? 'DONE' : null,
          enabled: !life.usedActions.contains(activity.id),
          onTap: () {
            final outcome = engine.act(activity.id);
            Navigator.of(context).pop();
            onChanged();
            _say(context, outcome.lines);
          },
        ),
    ],
  );
}

IconData _activityIcon(String id) {
  switch (id) {
    case 'study':
      return Icons.menu_book;
    case 'gym':
      return Icons.fitness_center;
    case 'socialise':
      return Icons.groups;
    case 'overtime':
      return Icons.schedule;
    case 'meditate':
      return Icons.self_improvement;
    case 'doctor':
      return Icons.local_hospital;
    case 'party':
      return Icons.nightlife;
    case 'invest':
      return Icons.trending_up;
    case 'date':
      return Icons.favorite;
    case 'propose':
      return Icons.diamond;
    case 'child':
      return Icons.child_care;
    case 'read':
      return Icons.library_books;
    default:
      return Icons.bolt;
  }
}

Color _activityColor(String id) {
  switch (id) {
    case 'study':
    case 'read':
      return AppColors.sky;
    case 'gym':
    case 'doctor':
      return AppColors.mint;
    case 'socialise':
    case 'party':
      return AppColors.gold;
    case 'date':
    case 'propose':
    case 'child':
      return AppColors.coral;
    case 'invest':
    case 'overtime':
      return AppColors.lilac;
    default:
      return AppColors.gold;
  }
}

Future<void> openCareerSheet(
  BuildContext context,
  LifeEngine engine,
  VoidCallback onChanged,
) {
  final life = engine.life;
  final current = careerById(life.jobId);
  final jobs = kCareers.where((c) => life.age >= c.minAge).toList();
  final canStudy = life.degree == null && life.studyingFor == null;

  return _openSheet(
    context,
    title: 'Career',
    subtitle: 'Work pays the bills. It also eats your years.',
    children: [
      Container(
        padding: const EdgeInsets.all(14),
        margin: const EdgeInsets.only(bottom: 14),
        decoration: panelDecoration(border: AppColors.gold.withOpacity(0.35)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              current == null
                  ? (life.retired ? 'Retired' : 'Unemployed')
                  : current.rankFor(life.jobLevel),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              current == null
                  ? 'No salary is coming in this year.'
                  : '${Life.formatMoney(current.payFor(life.jobLevel))} a year - '
                      '${life.yearsInJob} years of service',
              style: const TextStyle(fontSize: 12, color: AppColors.muted),
            ),
            if (current != null) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: [
                  OutlinedButton(
                    onPressed: () {
                      final outcome = engine.quitJob();
                      Navigator.of(context).pop();
                      onChanged();
                      _say(context, outcome.lines);
                    },
                    child: const Text('Quit'),
                  ),
                  if (life.age >= 55)
                    OutlinedButton(
                      onPressed: () {
                        final outcome = engine.retire();
                        Navigator.of(context).pop();
                        onChanged();
                        _say(context, outcome.lines);
                      },
                      child: const Text('Retire'),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
      if (canStudy) ...[
        _Label('Education - ${Life.formatMoney(kDegreeCost)} tuition'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final major in kMajors)
              ActionChip(
                label: Text(major, style: const TextStyle(fontSize: 11)),
                backgroundColor: AppColors.surfaceAlt,
                side: const BorderSide(color: AppColors.stroke),
                onPressed: () {
                  final outcome = engine.enroll(major);
                  Navigator.of(context).pop();
                  onChanged();
                  _say(context, outcome.lines);
                },
              ),
          ],
        ),
        const SizedBox(height: 16),
      ],
      _Label('Open positions'),
      const SizedBox(height: 8),
      for (final job in jobs)
        _rowTile(
          icon: Icons.work_outline,
          color: AppColors.sky,
          title: job.title,
          subtitle:
              '${job.field} - ${Life.formatMoney(job.pay)} start - needs ${job.smarts} smarts'
              '${job.needsDegree ? ' - degree required' : ''}',
          enabled: !(job.needsDegree && life.degree == null),
          onTap: () {
            final outcome = engine.applyForJob(job);
            Navigator.of(context).pop();
            onChanged();
            _say(context, outcome.lines);
          },
        ),
    ],
  );
}

Future<void> openPeopleSheet(
  BuildContext context,
  LifeEngine engine,
  VoidCallback onChanged,
) {
  final life = engine.life;

  void run(String action) {
    final outcome = engine.act(action);
    Navigator.of(context).pop();
    onChanged();
    _say(context, outcome.lines);
  }

  return _openSheet(
    context,
    title: 'People',
    subtitle: 'Everyone who makes the years worth it.',
    children: [
      if (life.partner == null)
        const Text(
          'You are single. Dating is available from sixteen.',
          style: TextStyle(fontSize: 12.5, color: AppColors.muted),
        )
      else
        Container(
          padding: const EdgeInsets.all(16),
          decoration: panelDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                life.partner!,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                life.married ? 'Your spouse' : 'Your partner',
                style: const TextStyle(fontSize: 11, color: AppColors.muted),
              ),
              const SizedBox(height: 12),
              StatBar(
                label: 'Affection',
                value: life.love,
                color: AppColors.coral,
                icon: Icons.favorite,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (!life.married && life.age >= 20)
                    FilledButton.tonal(
                      onPressed: () => run('propose'),
                      child: const Text('Propose'),
                    ),
                  if (life.married && life.age <= 50)
                    FilledButton.tonal(
                      onPressed: () => run('child'),
                      child: const Text('Try for a child'),
                    ),
                ],
              ),
            ],
          ),
        ),
      const SizedBox(height: 14),
      if (life.children.isNotEmpty) ...[
        const _Label('Children'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final child in life.children)
              Pill(text: child, color: AppColors.mint, icon: Icons.child_care),
          ],
        ),
        const SizedBox(height: 16),
      ],
      _rowTile(
        icon: Icons.favorite,
        color: AppColors.coral,
        title: 'Go on a date',
        subtitle: 'Meet someone. It might go somewhere.',
        enabled: life.age >= 16 && !life.usedActions.contains('date'),
        onTap: () => run('date'),
      ),
      _rowTile(
        icon: Icons.groups,
        color: AppColors.sky,
        title: 'See your friends',
        subtitle: '${life.friends} people would pick up if you called.',
        enabled: !life.usedActions.contains('socialise'),
        onTap: () => run('socialise'),
      ),
    ],
  );
}

Future<void> openRiskSheet(
  BuildContext context,
  LifeEngine engine,
  VoidCallback onChanged,
) {
  final life = engine.life;

  return _openSheet(
    context,
    title: 'Take a risk',
    subtitle: 'Fast money, real consequences.',
    children: [
      for (final crime in kCrimes)
        _rowTile(
          icon: Icons.local_police_outlined,
          color: AppColors.coral,
          title: crime.title,
          subtitle: crime.description,
          trailing:
              '${Life.formatMoney(crime.minReward)}-${Life.formatMoney(crime.maxReward)} - ${crime.risk}% caught',
          enabled: life.age >= crime.minAge &&
              life.prisonYears == 0 &&
              !life.usedActions.contains('crime_${crime.id}'),
          onTap: () {
            final outcome = engine.commitCrime(crime);
            Navigator.of(context).pop();
            onChanged();
            _say(context, outcome.lines);
          },
        ),
      const SizedBox(height: 6),
      const Text(
        'Being caught usually means prison, and prison stops everything.',
        style: TextStyle(fontSize: 11, color: AppColors.muted),
      ),
    ],
  );
}

class _Label extends StatelessWidget {
  final String text;

  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        fontSize: 10,
        letterSpacing: 1.5,
        fontWeight: FontWeight.w700,
        color: AppColors.muted,
      ),
    );
  }
}
