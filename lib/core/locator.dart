import 'package:get_it/get_it.dart';
import '../core/api_provider.dart';

final GetIt locator = GetIt.instance;

void setupLocator() {
  // locator.registerLazySingleton(() => NavigationService());
  locator.registerFactory(() => ApiProvider());
}
