
import 'package:app_lnj/features/store/domain/entity/store_entity.dart';
import 'package:app_lnj/features/store/presentation/bloc/store_bloc.dart';
import 'package:app_lnj/features/store/presentation/widgets/store_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StoresScreen extends StatefulWidget {
  const StoresScreen({super.key});

  @override
  State<StoresScreen> createState() => _StoresScreenState();
}

class _StoresScreenState extends State<StoresScreen> {
  List<StoreEntity> Stores = [];
  @override
  void initState() {
    super.initState();
    context.read<StoreBloc>().add(StoreLoad());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<StoreBloc, StoreState>(
      listener: (context, state) {
        if (state is StoreError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        if (state is StoreLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is StoreLoaded) {
          final stores = state.stores;
          print('Загрузило');
          if (stores.isEmpty) {
            return const Center(child: Text("LIST IS EMPTY"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: stores.length,
            itemBuilder: (_, i) {
              print("LIST VIEW");
              return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: StoreWidget(store: stores[i]),
              );
            },
          );
        }

        if (state is StoreError) {
          print(state.message);
          return Center(child: Text("Error: ${state.message}"));
        }

        return const SizedBox(); // fallback
      },
    );
  }
}
