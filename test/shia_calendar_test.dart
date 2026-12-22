import 'package:pasoonate/pasoonate.dart';
import 'package:test/test.dart';

void main() {
  test('year starts right after the months of the previous year', () {
    final calendar = ShiaCalendar();

    for (var year = 1300; year < 1500; year++) {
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
      '2027/06/06': '1449/01/01',
      '2028/01/28': '1449/09/01',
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

  test('official dates', () {
    const dates = {
      '1398/01/20': '1440/08/03',
      '1398/02/17': '1440/09/01',
      '1398/03/15': '1440/10/01',
      '1401/01/14': '1443/09/01',
      '1401/02/13': '1443/10/01',
      '1401/04/19': '1443/12/10',
      '1406/01/19': '1448/11/01',
      '1406/02/18': '1448/12/01',
    };

    dates.forEach((jalali, shia) {
      expect(
          Pasoonate.make(0, 0)
              .jalali()
              .parse('yyyy/MM/dd', jalali)
              .shia()
              .format('yyyy/MM/dd'),
          shia);
      expect(
          Pasoonate.make(0, 0)
              .shia()
              .parse('yyyy/MM/dd', shia)
              .jalali()
              .format('yyyy/MM/dd'),
          jalali);
    });
  });
}
