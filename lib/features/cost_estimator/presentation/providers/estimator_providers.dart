import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/datasources/config_datasource.dart';
import '../../domain/models/transport_rates.dart';

part 'estimator_providers.g.dart';

@Riverpod(keepAlive: true)
ConfigDataSource configDataSource(Ref ref) => AppConfig.useMockData
    ? MockConfigDataSource()
    : ApiConfigDataSource(ref.watch(dioProvider));

/// Cấu hình giá dùng chung: estimator, thưởng xu review, thưởng đăng ký.
@Riverpod(keepAlive: true)
Future<PricingConfig> pricingConfig(Ref ref) =>
    ref.watch(configDataSourceProvider).fetchPricing();
