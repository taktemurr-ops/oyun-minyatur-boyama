import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_minyatur_boyama/oyun_minyatur_boyama.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(minyaturBoyamaConfig.title.length, 33);
    expect(minyaturBoyamaConfig.tagline.length, 33);
    for (final s in minyaturBoyamaConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(minyaturBoyamaConfig.gameId, minyaturBoyamaId);
    expect(minyaturBoyamaRules.gameId, minyaturBoyamaId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(minyaturBoyamaRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: minyaturBoyamaId, optionalMechanics: minyaturBoyamaRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(minyaturBoyamaRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
