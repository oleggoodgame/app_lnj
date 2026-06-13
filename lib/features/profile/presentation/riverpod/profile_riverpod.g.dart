// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_riverpod.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProfileRiverpod)
final profileRiverpodProvider = ProfileRiverpodProvider._();

final class ProfileRiverpodProvider
    extends $AsyncNotifierProvider<ProfileRiverpod, Account> {
  ProfileRiverpodProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileRiverpodProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileRiverpodHash();

  @$internal
  @override
  ProfileRiverpod create() => ProfileRiverpod();
}

String _$profileRiverpodHash() => r'0a919d01429bbe0c17efa3ea92a601044c0b3eb6';

abstract class _$ProfileRiverpod extends $AsyncNotifier<Account> {
  FutureOr<Account> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Account>, Account>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Account>, Account>,
              AsyncValue<Account>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
