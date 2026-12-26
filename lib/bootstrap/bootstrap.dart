import 'dart:async';
import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/widgets.dart';
import 'package:qoshni/app/app.dart';
import 'package:qoshni/bootstrap/remembered_choices.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/config/app_environment.dart';
import 'package:qoshni/core/error/error_reporter.dart';
import 'package:qoshni/core/localization/locale_controller.dart';
import 'package:qoshni/core/logging/app_logger.dart';
import 'package:qoshni/core/mapbox/mapbox_initializer.dart';
import 'package:qoshni/core/network/api_client.dart';
import 'package:qoshni/core/network/backend_warmup.dart';
import 'package:qoshni/core/theme/theme_controller.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/auth/presentation/auth_controller.dart';
import 'package:qoshni/features/checkout/application/qoshni_cart_service.dart';
import 'package:qoshni/features/home/presentation/favorites/favorites_controller.dart';

/// Everything runs in one guarded zone. The binding must start inside it: taps and
/// timers run in the zone the binding was created in, and their errors go there too.
void bootstrap(AppEnvironment environment) {
  final reporter = ErrorReporter(environment: environment.name);

  void onUncaught(Object error, StackTrace? stackTrace) {
    if (getIt.isRegistered<AppLogger>()) {
      getIt<AppLogger>().error('Uncaught error', error: error, stackTrace: stackTrace);
    }
    unawaited(reporter.report(error, stackTrace));
  }

  runZonedGuarded(() => _start(environment, reporter, onUncaught), onUncaught);
}

Future<void> _start(
  AppEnvironment environment,
  ErrorReporter reporter,
  void Function(Object error, StackTrace? stackTrace) onUncaught,
) async {
  WidgetsFlutterBinding.ensureInitialized();
  // Errors the engine finds outside the zone, such as in plugin callbacks.
  PlatformDispatcher.instance.onError = (error, stackTrace) {
    onUncaught(error, stackTrace);
    return true;
  };
  initializeMapboxIfConfigured();

  final config = AppConfig.forEnvironment(environment);
  await configureDependencies(config);

  final logger = getIt<AppLogger>();
  logger.info('Bootstrapping QO\'SHNI (${config.environment.label})');

  // Wake a sleeping backend in the background; never blocks startup.
  unawaited(
    warmUpBackend(
      apiClient: getIt<ApiClient>(),
      config: config,
      logger: logger,
    ),
  );

  // Read before the first frame, so the language and theme do not jump. A slow
  // storage does not hold the start back; the choices then arrive later.
  await RememberedChoices(
    cart: getIt<QoshniCartService>(),
    favorites: getIt<FavoritesController>(),
    locale: getIt<LocaleController>(),
    theme: getIt<ThemeController>(),
  ).restore().timeout(const Duration(seconds: 1), onTimeout: () {});

  // Sign back in with a session saved by an earlier run; never blocks startup.
  unawaited(getIt<AuthController>().restoreSession());

  FlutterError.onError = (details) {
    logger.error(
      'Flutter framework error',
      error: details.exception,
      stackTrace: details.stack,
    );
    // A picture that does not load is a connection problem, not a crash.
    if (!details.silent && details.library != 'image resource service') {
      unawaited(reporter.report(details.exception, details.stack));
    }
  };

  runApp(const QoshniApp());
}
