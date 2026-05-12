import 'package:app_lnj/features/concert/domain/entity/concert_entity.dart';
import 'package:app_lnj/features/concert/presentation/bloc/concert_bloc.dart';
import 'package:app_lnj/features/concert/presentation/widgets/concert_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConcertScreen extends StatefulWidget {
  const ConcertScreen({super.key});

  @override
  State<ConcertScreen> createState() => _ConcertScreenState();
}

class _ConcertScreenState extends State<ConcertScreen> {
  List<ConcertEntity> concerts = [];
  @override
  void initState() {
    super.initState();
    context.read<ConcertBloc>().add(ConcertLoad());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ConcertBloc, ConcertState>(
      listener: (context, state) {
        if (state is ConcertError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        if (state is ConcertLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is ConcertAdd) {
          context.read<ConcertBloc>().add(ConcertLoad());
        }
        if (state is ConcertLoaded) {
          final concerts = state.concerts;
          print('Загрузило');
          if (concerts.isEmpty) {
            return const Center(child: Text("LIST IS EMPTY"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: concerts.length,
            itemBuilder: (_, i) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ConcertWidget(concert: concerts[i]),
              );
            },
          );
        }

        if (state is ConcertError) {
          return Center(child: Text("Error: ${state.message}"));
        }

        return const SizedBox(); // fallback
      },
    );
  }
}
