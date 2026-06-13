// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FavoriteProvider)
final favoriteProviderProvider = FavoriteProviderProvider._();

final class FavoriteProviderProvider
    extends $AsyncNotifierProvider<FavoriteProvider, List<FavoriteEntity>> {
  FavoriteProviderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoriteProviderProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoriteProviderHash();

  @$internal
  @override
  FavoriteProvider create() => FavoriteProvider();
}

String _$favoriteProviderHash() => r'50f63976898c357df7876a34220e4a0208983c96';

abstract class _$FavoriteProvider extends $AsyncNotifier<List<FavoriteEntity>> {
  FutureOr<List<FavoriteEntity>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<FavoriteEntity>>, List<FavoriteEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<FavoriteEntity>>,
                List<FavoriteEntity>
              >,
              AsyncValue<List<FavoriteEntity>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
