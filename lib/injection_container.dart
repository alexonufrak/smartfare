import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  // External dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton(() => sharedPreferences);
  
  // Dio configuration
  getIt.registerLazySingleton(() => Dio());
  
  // TODO: Register repositories, data sources, and use cases here
  // This will be expanded as we implement features
}