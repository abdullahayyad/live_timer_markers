import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:live_timer_markers/live_timer_markers.dart';

void main() {
  final start = DateTime(2026, 1, 1, 12);
  const marker = Marker(markerId: MarkerId('order'));

  group('TimerMarker.countUp', () {
    final timer = TimerMarker.countUp(marker: marker, since: start);

    test('counts the time elapsed since the start', () {
      final now = start.add(const Duration(minutes: 4, seconds: 27));
      expect(timer.durationAt(now), const Duration(minutes: 4, seconds: 27));
    });

    test('rounds down to whole seconds', () {
      final now = start.add(const Duration(seconds: 2, milliseconds: 900));
      expect(timer.durationAt(now), const Duration(seconds: 2));
    });

    test('shows zero before the start', () {
      final now = start.subtract(const Duration(seconds: 30));
      expect(timer.durationAt(now), Duration.zero);
    });

    test('keeps the marker id', () {
      expect(timer.markerId, const MarkerId('order'));
      expect(timer.direction, TimerDirection.countUp);
    });
  });

  group('TimerMarker.countDown', () {
    final end = start.add(const Duration(minutes: 10));
    final timer = TimerMarker.countDown(marker: marker, until: end);

    test('counts the time left until the end', () {
      expect(timer.durationAt(start), const Duration(minutes: 10));
      expect(timer.direction, TimerDirection.countDown);
    });

    test('rounds up to whole seconds', () {
      final now = end.subtract(const Duration(milliseconds: 1500));
      expect(timer.durationAt(now), const Duration(seconds: 2));
    });

    test('stops at zero', () {
      expect(timer.durationAt(end), Duration.zero);
      final later = end.add(const Duration(minutes: 3));
      expect(timer.durationAt(later), Duration.zero);
    });

    test('is finished from the end time on', () {
      expect(timer.isFinishedAt(start), isFalse);
      expect(timer.isFinishedAt(end), isTrue);
      expect(
        TimerMarker.countUp(marker: marker, since: start).isFinishedAt(end),
        isFalse,
      );
    });
  });

  group('TimerMarker.countDown with overtime', () {
    final end = start.add(const Duration(minutes: 10));
    final timer = TimerMarker.countDown(
      marker: marker,
      until: end,
      overtime: true,
    );

    test('counts down as usual before the end', () {
      expect(timer.durationAt(start), const Duration(minutes: 10));
      expect(timer.durationAt(end), Duration.zero);
    });

    test('goes negative past the end, in whole seconds', () {
      final later = end.add(const Duration(minutes: 1, milliseconds: 23900));
      expect(
        timer.durationAt(later),
        const Duration(minutes: -1, seconds: -23),
      );
      expect(formatTimerLabel(timer.durationAt(later)), '-01:23');
      // Less than a second late still reads zero.
      final justLate = end.add(const Duration(milliseconds: 400));
      expect(timer.durationAt(justLate), Duration.zero);
    });
  });
}
