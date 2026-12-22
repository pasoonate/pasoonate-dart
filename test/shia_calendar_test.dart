import 'package:pasoonate/pasoonate.dart';
import 'package:test/test.dart';

void main() {
  test('year starts right after the months of the previous year', () {
    final calendar = ShiaCalendar();

    for (var year = 1447; year < 1460; year++) {
      var start = calendar.julianDayFirstOfYear(year);

      for (var month = 1; month <= 12; month++) {
        start += calendar.daysInMonth(year, month);
      }

      expect(calendar.julianDayFirstOfYear(year + 1), start);
    }
  });

  test('every date converts both ways', () {
    final calendar = ShiaCalendar();

    for (var year = 1300; year < 1500; year++) {
      for (var month = 1; month <= 12; month++) {
        for (var day = 1; day <= calendar.daysInMonth(year, month); day++) {
          final date = calendar.julianDayToDate(
              calendar.dateToJulianDay(year, month, day, 12, 0, 0));

          expect([date.year, date.month, date.day], [year, month, day]);
        }
      }
    }
  });

  test('new years', () {
    const newYears = {
      '2019/09/01': '1441/01/01',
      '2024/07/07': '1446/01/01',
      '2025/06/27': '1447/01/01',
      '2026/06/15': '1447/12/29',
      '2026/06/16': '1448/01/01',
    };

    newYears.forEach((gregorian, shia) {
      expect(
          Pasoonate.make(0, 0)
              .gregorian()
              .parse('yyyy/MM/dd', gregorian)
              .shia()
              .format('yyyy/MM/dd'),
          shia);
    });
  });
}
