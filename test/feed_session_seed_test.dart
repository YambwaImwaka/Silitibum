import 'package:flutter_test/flutter_test.dart';
import 'package:shortzz/common/service/api/post_service.dart';

void main() {
  test('feed session seeds are long and freshly generated', () {
    final first = PostService.createFeedSeed();
    final second = PostService.createFeedSeed();

    expect(first, hasLength(32));
    expect(first, matches(RegExp(r'^[0-9a-f]{32}$')));
    expect(second, hasLength(32));
    expect(second, isNot(first));
  });
}
