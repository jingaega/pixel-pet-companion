import 'package:flutter_test/flutter_test.dart';
import 'package:pixel_pet_companion/core/storage/local_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('restores saved pet state from a new LocalStore instance', () async {
    const timestamp = '2025-11-01T12:00:00.000Z';

    await LocalStore().write(
      hunger: 25,
      happiness: 72,
      energy: 42,
      coins: 3,
      sleeping: true,
      lastUpdatedIso: timestamp,
    );

    expect(await LocalStore().read(), {
      'hunger': 25,
      'happiness': 72,
      'energy': 42,
      'coins': 3,
      'sleeping': true,
      'last_updated': timestamp,
    });
  });
}
