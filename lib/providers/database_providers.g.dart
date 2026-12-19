// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appDatabase)
const appDatabaseProvider = AppDatabaseProvider._();

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  const AppDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$appDatabaseHash() => r'4db1c5efe1a73afafa926c6e91d12e49a68b1abc';

@ProviderFor(timeBankUsageUseCase)
const timeBankUsageUseCaseProvider = TimeBankUsageUseCaseProvider._();

final class TimeBankUsageUseCaseProvider
    extends
        $FunctionalProvider<
          TimeBankUsageUseCase,
          TimeBankUsageUseCase,
          TimeBankUsageUseCase
        >
    with $Provider<TimeBankUsageUseCase> {
  const TimeBankUsageUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'timeBankUsageUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timeBankUsageUseCaseHash();

  @$internal
  @override
  $ProviderElement<TimeBankUsageUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TimeBankUsageUseCase create(Ref ref) {
    return timeBankUsageUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TimeBankUsageUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TimeBankUsageUseCase>(value),
    );
  }
}

String _$timeBankUsageUseCaseHash() =>
    r'09105f2638bab6f1bb2cc0a972f4c2e76af2c833';

@ProviderFor(usageRepository)
const usageRepositoryProvider = UsageRepositoryProvider._();

final class UsageRepositoryProvider
    extends
        $FunctionalProvider<UsageRepository, UsageRepository, UsageRepository>
    with $Provider<UsageRepository> {
  const UsageRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'usageRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$usageRepositoryHash();

  @$internal
  @override
  $ProviderElement<UsageRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UsageRepository create(Ref ref) {
    return usageRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UsageRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UsageRepository>(value),
    );
  }
}

String _$usageRepositoryHash() => r'9c34d3adf9fc22cbe3db1bcbebb21247cc1b824a';

@ProviderFor(databaseSeedUseCase)
const databaseSeedUseCaseProvider = DatabaseSeedUseCaseProvider._();

final class DatabaseSeedUseCaseProvider
    extends
        $FunctionalProvider<
          DatabaseSeedUseCase,
          DatabaseSeedUseCase,
          DatabaseSeedUseCase
        >
    with $Provider<DatabaseSeedUseCase> {
  const DatabaseSeedUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'databaseSeedUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$databaseSeedUseCaseHash();

  @$internal
  @override
  $ProviderElement<DatabaseSeedUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DatabaseSeedUseCase create(Ref ref) {
    return databaseSeedUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DatabaseSeedUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DatabaseSeedUseCase>(value),
    );
  }
}

String _$databaseSeedUseCaseHash() =>
    r'841fe17c942865db5c72f32ef8ad0d1d9c114230';

@ProviderFor(timeBankManagementUseCase)
const timeBankManagementUseCaseProvider = TimeBankManagementUseCaseProvider._();

final class TimeBankManagementUseCaseProvider
    extends
        $FunctionalProvider<
          TimeBankManagementUseCase,
          TimeBankManagementUseCase,
          TimeBankManagementUseCase
        >
    with $Provider<TimeBankManagementUseCase> {
  const TimeBankManagementUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'timeBankManagementUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timeBankManagementUseCaseHash();

  @$internal
  @override
  $ProviderElement<TimeBankManagementUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TimeBankManagementUseCase create(Ref ref) {
    return timeBankManagementUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TimeBankManagementUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TimeBankManagementUseCase>(value),
    );
  }
}

String _$timeBankManagementUseCaseHash() =>
    r'89bbcd9bf01deb3e3ab43009bdcbd6c42de83781';

@ProviderFor(databaseSeedRunner)
const databaseSeedRunnerProvider = DatabaseSeedRunnerProvider._();

final class DatabaseSeedRunnerProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  const DatabaseSeedRunnerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'databaseSeedRunnerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$databaseSeedRunnerHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return databaseSeedRunner(ref);
  }
}

String _$databaseSeedRunnerHash() =>
    r'542c7fa3a69a4efe29a4fb08a4c97028c7f5220a';
