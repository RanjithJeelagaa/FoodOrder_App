import 'package:flutter_test/flutter_test.dart';
import 'package:fooddel_app/menu.dart';

void main() {
  final menu = buildMenuItems();

  test('each menu entry has a distinct ID and a positive price', () {
    expect(menu.map((item) => item['id']).toSet(), hasLength(menu.length));
    for (final item in menu) {
      expect(item['price'], greaterThan(0));
      expect(item['name'], isNotEmpty);
    }
  });

  test('the six categories contain 81 sample entries', () {
    expect(menu, hasLength(81));
    expect(menu.map((item) => item['category']).toSet(), hasLength(6));
  });
}
