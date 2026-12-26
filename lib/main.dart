import 'package:qoshni/bootstrap/bootstrap.dart';
import 'package:qoshni/core/config/app_environment.dart';

/// Default entrypoint → production.
void main() => bootstrap(AppEnvironment.production);
