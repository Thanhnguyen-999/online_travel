import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/app_config.dart';
import '../storage/local_storage.dart';

part 'core_providers.g.dart';

/// Được override trong main() sau khi SharedPreferences.getInstance().
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) =>
    throw UnimplementedError('Override sharedPreferencesProvider trong main()');

@Riverpod(keepAlive: true)
LocalStorage localStorage(Ref ref) =>
    LocalStorage(ref.watch(sharedPreferencesProvider));

/// Dio client cho API admin thật (chưa dùng khi useMockData = true).
@Riverpod(keepAlive: true)
Dio dio(Ref ref) => Dio(
      BaseOptions(
        baseUrl: AppConfig.apiBaseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
