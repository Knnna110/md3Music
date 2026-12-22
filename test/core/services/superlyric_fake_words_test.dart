import 'package:flutter_test/flutter_test.dart';
import 'package:md3music/core/services/desktop_lyric_service.dart';

void main() {
  test('英文按词切分并覆盖整行时长', () {
    final words = synthesizeSuperLyricWords("Moon's up high", 1000, 3000);

    expect(words.map((w) => w.text).join(), "Moon's up high");
    expect(words.length, 3);
    expect(words.first.startTime, 1000);
    expect(words.last.startTime + words.last.duration, 3000);
    for (var i = 1; i < words.length; i++) {
      expect(words[i].startTime, greaterThanOrEqualTo(words[i - 1].startTime));
      expect(words[i].startTime + words[i].duration,
          greaterThanOrEqualTo(words[i - 1].startTime + words[i - 1].duration));
    }
  });

  test('中文按字切分', () {
    final words = synthesizeSuperLyricWords('月亮高悬', 500, 2500);

    expect(words.map((w) => w.text).toList(), ['月', '亮', '高', '悬']);
    expect(words.first.startTime, 500);
    expect(words.last.startTime + words.last.duration, 2500);
  });

  test('空白文本或非法时长不生成逐字', () {
    expect(synthesizeSuperLyricWords('   ', 0, 1000), isEmpty);
    expect(synthesizeSuperLyricWords('\u00A0', 0, 1000), isEmpty);
    expect(synthesizeSuperLyricWords('你好', 1000, 1000), isEmpty);
    expect(synthesizeSuperLyricWords('你好', 1000, 500), isEmpty);
  });
}
