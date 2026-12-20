import 'package:flutter_test/flutter_test.dart';
import 'package:kaneltravelguide_app/core/utils/helpers.dart';
import 'package:kaneltravelguide_app/models/tour.dart';
import 'package:kaneltravelguide_app/models/transport.dart';

void main() {
  group('AppHelpers.isDateInPast', () {
    final ref = DateTime(2026, 12, 20, 17, 30);

    test('identifies dates before today as past', () {
      expect(AppHelpers.isDateInPast(DateTime(2026, 12, 4), now: ref), isTrue);
      expect(AppHelpers.isDateInPast(DateTime(2026, 12, 19), now: ref), isTrue);
    });

    test('treats today and future dates as not past', () {
      expect(AppHelpers.isDateInPast(DateTime(2026, 12, 20), now: ref), isFalse);
      expect(AppHelpers.isDateInPast(DateTime(2026, 12, 25), now: ref), isFalse);
      expect(AppHelpers.isDateInPast(DateTime(2027, 1, 8), now: ref), isFalse);
      expect(AppHelpers.isDateInPast(null, now: ref), isFalse);
    });
  });

  group('AppHelpers.isScheduleInPast', () {
    final ref = DateTime(2026, 12, 20, 14, 0);

    test('treats past calendar date as past', () {
      expect(AppHelpers.isScheduleInPast(DateTime(2026, 12, 19), '23:00', now: ref), isTrue);
    });

    test('compares departureTime when schedule is today', () {
      expect(AppHelpers.isScheduleInPast(DateTime(2026, 12, 20), '07:30:00', now: ref), isTrue);
      expect(AppHelpers.isScheduleInPast(DateTime(2026, 12, 20), '14:30:00', now: ref), isFalse);
    });

    test('treats future calendar date as upcoming', () {
      expect(AppHelpers.isScheduleInPast(DateTime(2026, 12, 22), '07:30:00', now: ref), isFalse);
    });
  });

  group('TourModel.upcomingDepartures', () {
    test('filters out past departures and sorts upcoming dates ascending', () {
      final today = DateTime.now();
      final pastDate = DateTime(today.year, today.month, today.day).subtract(const Duration(days: 5));
      final futureLater = DateTime(today.year, today.month, today.day).add(const Duration(days: 15));
      final futureEarlier = DateTime(today.year, today.month, today.day).add(const Duration(days: 5));

      final tour = TourModel(
        tourId: 1,
        tourName: 'Test Tour',
        departures: [
          TourDeparture(departureId: 1, departureDate: pastDate),
          TourDeparture(departureId: 2, departureDate: futureLater),
          TourDeparture(departureId: 3, departureDate: futureEarlier),
        ],
      );

      expect(tour.hasUpcomingDepartures, isTrue);
      expect(tour.upcomingDepartures.map((d) => d.departureId).toList(), [3, 2]);
    });

    test('reports no upcoming departures when all are in the past', () {
      final today = DateTime.now();
      final pastDate = DateTime(today.year, today.month, today.day).subtract(const Duration(days: 1));
      final tour = TourModel(
        tourId: 2,
        tourName: 'Expired Tour',
        departures: [TourDeparture(departureId: 1, departureDate: pastDate)],
      );

      expect(tour.hasUpcomingDepartures, isFalse);
      expect(tour.upcomingDepartures, isEmpty);
    });
  });

  group('TransportSchedule.isUpcoming', () {
    test('marks past schedules as not upcoming and future schedules as upcoming', () {
      final today = DateTime.now();
      final past = TransportSchedule(
        scheduleId: 1,
        departureDate: DateTime(today.year, today.month, today.day).subtract(const Duration(days: 2)),
        departureTime: '08:00:00',
      );
      final future = TransportSchedule(
        scheduleId: 2,
        departureDate: DateTime(today.year, today.month, today.day).add(const Duration(days: 2)),
        departureTime: '08:00:00',
      );

      expect(past.isPast, isTrue);
      expect(past.isUpcoming, isFalse);
      expect(future.isPast, isFalse);
      expect(future.isUpcoming, isTrue);
    });
  });
}
