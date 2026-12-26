import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/config/app_environment.dart';

void main() {
  test('every environment starts without a server address by default', () {
    for (final env in AppEnvironment.values) {
      expect(AppConfig.forEnvironment(env).apiConfigured, isFalse);
    }
  });
}
