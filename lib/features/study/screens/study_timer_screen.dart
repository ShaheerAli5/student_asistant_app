import 'dart:async';
import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_button.dart';

enum TimerMode { focus, shortBreak, longBreak }

class StudyTimerScreen extends StatefulWidget {
  const StudyTimerScreen({super.key});

  @override
  State<StudyTimerScreen> createState() => _StudyTimerScreenState();
}

class _StudyTimerScreenState extends State<StudyTimerScreen> {
  TimerMode _mode = TimerMode.focus;
  late int _totalSeconds;
  late int _secondsRemaining;
  bool _isRunning = false;
  Timer? _timer;
  String _selectedSubject = 'Database Systems';

  final List<String> _subjects = [
    'Database Systems',
    'Operating Systems',
    'Software Engineering',
    'Computer Networks',
    'Mathematics'
  ];

  @override
  void initState() {
    super.initState();
    _resetTimerForMode();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _resetTimerForMode() {
    _timer?.cancel();
    _isRunning = false;
    switch (_mode) {
      case TimerMode.focus:
        _totalSeconds = 25 * 60;
        break;
      case TimerMode.shortBreak:
        _totalSeconds = 5 * 60;
        break;
      case TimerMode.longBreak:
        _totalSeconds = 15 * 60;
        break;
    }
    _secondsRemaining = _totalSeconds;
    setState(() {});
  }

  void _toggleTimer(AppState state) {
    if (_isRunning) {
      _timer?.cancel();
      setState(() => _isRunning = false);
    } else {
      setState(() => _isRunning = true);
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_secondsRemaining > 0) {
          setState(() {
            _secondsRemaining--;
          });
        } else {
          timer.cancel();
          setState(() => _isRunning = false);
          if (_mode == TimerMode.focus) {
            final minutesSpent = _totalSeconds ~/ 60;
            state.recordStudySession(_selectedSubject, minutesSpent);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('🎉 Focus session finished! Recorded $minutesSpent mins for $_selectedSubject.')),
            );
          }
        }
      });
    }
  }

  String _formatTimeDisplay(int totalSecs) {
    final mins = totalSecs ~/ 60;
    final secs = totalSecs % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final progress = _totalSeconds == 0 ? 0.0 : (_secondsRemaining / _totalSeconds);

    return AppScaffold(
      title: 'Pomodoro Study Timer',
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Mode Segment Switcher
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: AppRadius.borderRound,
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Row(
                children: [
                  _buildModeTab('Focus (25m)', TimerMode.focus),
                  _buildModeTab('Short Break (5m)', TimerMode.shortBreak),
                  _buildModeTab('Long Break (15m)', TimerMode.longBreak),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Subject Selector Dropdown
            Text('Current Study Subject', style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            DropdownButton<String>(
              value: _selectedSubject,
              isExpanded: true,
              items: _subjects.map((s) => DropdownMenuItem(value: s, child: Text(s, style: AppTextStyles.h3))).toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedSubject = val);
              },
            ),
            const SizedBox(height: AppSpacing.xxl),

            // Main Circular Progress Timer
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 240,
                  height: 240,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 14,
                    backgroundColor: AppColors.primary.withOpacity(0.12),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      _mode == TimerMode.focus ? AppColors.primary : AppColors.secondary,
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _formatTimeDisplay(_secondsRemaining),
                      style: AppTextStyles.display.copyWith(fontSize: 52, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _isRunning ? 'STAY FOCUSED' : 'PAUSED',
                      style: AppTextStyles.caption.copyWith(letterSpacing: 1.5, color: AppColors.primary),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),

            // Control Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton.large(
                  heroTag: 'timer_play',
                  backgroundColor: AppColors.primary,
                  onPressed: () => _toggleTimer(state),
                  child: Icon(_isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded, color: Colors.white, size: 42),
                ),
                const SizedBox(width: AppSpacing.lg),
                IconButton(
                  icon: const Icon(Icons.refresh_rounded, size: 32),
                  onPressed: _resetTimerForMode,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),

            // Today's Study Time Stats
            AppCard(
              backgroundColor: AppColors.secondary.withOpacity(0.08),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text('Today\'s Total', style: AppTextStyles.caption),
                      const SizedBox(height: 2),
                      Text(
                        '${state.todayStudyMinutes ~/ 60}h ${state.todayStudyMinutes % 60}m',
                        style: AppTextStyles.h2.copyWith(color: AppColors.secondary),
                      ),
                    ],
                  ),
                  Container(height: 30, width: 1, color: AppColors.borderLight),
                  Column(
                    children: [
                      Text('Daily Goal', style: AppTextStyles.caption),
                      const SizedBox(height: 2),
                      Text('4h 00m', style: AppTextStyles.h2),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModeTab(String label, TimerMode mode) {
    final selected = _mode == mode;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          _mode = mode;
          _resetTimerForMode();
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : Colors.transparent,
            borderRadius: AppRadius.borderRound,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextStyles.caption.copyWith(
              color: selected ? Colors.white : Theme.of(context).textTheme.bodySmall?.color,
              fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
