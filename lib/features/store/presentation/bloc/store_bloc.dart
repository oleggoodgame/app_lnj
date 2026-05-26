import 'dart:async';
import 'dart:io';

import 'package:app_lnj/features/store/domain/entity/store_entity.dart';
import 'package:app_lnj/features/store/domain/store_domain_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'store_event.dart';
part 'store_state.dart';

class StoreBloc extends Bloc<StoreEvent, StoreState> {
  final StoreDomainRepository repository;

  StoreBloc(this.repository) : super(StoreInitial()) {
    on<StoreLoad>(_onLoadStores);
    on<StoreAdd>(_onAddStore);
    on<StoreDelete>(_onStoreDelete);
  }
  Future<void> _onLoadStores(StoreLoad event, Emitter<StoreState> emit) async {
    emit(StoreLoading());
    // print("ГРУЗИМ КОНЦЕРТИ");

    try {
      final stores = await repository.loadStore();
      print("BLOC:");
      print(stores.last);
      // print("Концерти з BLOC");
      print(stores);
      emit(StoreLoaded(stores: stores));
      // print("НАЙШЛИ");
    } catch (e) {
      emit(StoreError(e.toString()));
    }
  }

  Future<void> _onAddStore(StoreAdd event, Emitter<StoreState> emit) async {
    emit(StoreLoading());

    try {
      final urlPhoto = await repository.getUrlImage(event.photoUrl);
      await repository.addStore(
        name: event.name,
        price: event.price,
        available: event.available,
        description: event.description,
        photoUrl: urlPhoto,
      );
      print("Додаємо концерт");

      // if (s.isEmpty) {
      //   emit(StoreLoaded(stores: stores));
      // } else {
      //   emit(StoreError("Store not found"));
      // }
    } catch (e) {
      emit(StoreError(e.toString()));
    }
  }

  Future<void> _onStoreDelete(
    StoreDelete event,
    Emitter<StoreState> emit,
  ) async {
    emit(StoreLoading());

    try {
      await repository.removeStore(event.storeEntity);
      print("Додаємо концерт");

      // if (s.isEmpty) {
      //   emit(StoreLoaded(stores: stores));
      // } else {
      //   emit(StoreError("Store not found"));
      // }
    } catch (e) {
      emit(StoreError(e.toString()));
    }
  }
}
