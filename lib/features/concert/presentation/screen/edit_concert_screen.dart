import 'package:app_lnj/features/concert/domain/entity/concert_entity.dart';
import 'package:app_lnj/features/concert/presentation/bloc/concert_bloc.dart';
import 'package:app_lnj/shared/widgets/custom_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class EditConcertScreen extends StatefulWidget {
  const EditConcertScreen({required this.concertEntity, super.key});
  final ConcertEntity concertEntity;
  @override
  State<EditConcertScreen> createState() => _EditConcertScreenState();
}

class _EditConcertScreenState extends State<EditConcertScreen> {
  final _titleController = TextEditingController();
  final _dataController = TextEditingController();

  final _urlController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _titleController.dispose();
    _urlController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    _titleController.text = widget.concertEntity.title;
    _dataController.text = widget.concertEntity.data;

    _urlController.text = widget.concertEntity.url.toString();

    super.initState();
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
          return Center(child: CircularProgressIndicator());
        }
        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CustomTextField(hint: 'Title', controller: _titleController),
              CustomTextField(hint: 'Description', controller: _dataController),
              CustomTextField(hint: 'Url', controller: _urlController),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _onSubmit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[700],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'SUBMIT',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _onSubmit() {
    print("_onSubmit");
    final String? title = _titleController.text.isEmpty
        ? null
        : _titleController.text;
    final String? data = _dataController.text.isEmpty
        ? null
        : _dataController.text;
    final String? url = _urlController.text.isEmpty
        ? null
        : _urlController.text;
    print("WORKED");
    final bloc = context.read<ConcertBloc>();

    bloc.add(ConcertEdit(widget.concertEntity.id, title, url, data));
    context.pop(true);
    bloc.add(ConcertLoad());
  }
}
