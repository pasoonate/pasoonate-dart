import 'package:pasoonate/pasoonate.dart';
import 'package:test/test.dart';

void main() {
  const pattern = 'yyyy/MM/dd';
  const yearBoundaries = {
    '1210/01/01': '1831/03/21',
    '1309/12/30': '1931/03/21',
    '1310/01/01': '1931/03/22',
    '1342/01/01': '1963/03/21',
    '1342/03/15': '1963/06/05',
    '1342/12/30': '1964/03/20',
    '1343/01/01': '1964/03/21',
    '1375/12/30': '1997/03/20',
    '1376/01/01': '1997/03/21',
    '1376/12/29': '1998/03/20',
    '1377/01/01': '1998/03/21',
    '1403/12/30': '2025/03/20',
    '1404/01/01': '2025/03/21',
    '1408/01/01': '2029/03/20',
    '1408/12/30': '2030/03/20',
    '1409/01/01': '2030/03/21',
    '1409/07/01': '2030/09/23',
    '1409/12/29': '2031/03/20',
    '1410/01/01': '2031/03/21',
    '1441/12/30': '2063/03/20',
    '1442/01/01': '2063/03/21',
  };

  yearBoundaries.forEach((jalali, gregorian) {
    test('$jalali is $gregorian', () {
      expect(
          Pasoonate.make(0, 0)
              .gregorian()
              .parse(pattern, gregorian)
              .jalali()
              .format(pattern),
          jalali);
      expect(
          Pasoonate.make(0, 0)
              .jalali()
              .parse(pattern, jalali)
              .gregorian()
              .format(pattern),
          gregorian);
    });
  });

  test('every day follows the previous one', () {
    final calendar = JalaliCalendar();
    var julianDay = calendar.dateToJulianDay(1100, 1, 1, 12, 0, 0);

    for (var year = 1100; year < 1600; year++) {
      for (var month = 1; month <= 12; month++) {
        for (var day = 1;
            day <= calendar.daysInMonth(year, month);
            day++, julianDay++) {
          final date = calendar.julianDayToDate(julianDay);

          expect([date.year, date.month, date.day], [year, month, day]);
          expect(
              calendar.dateToJulianDay(year, month, day, 12, 0, 0), julianDay);
        }
      }
    }
  });
}
