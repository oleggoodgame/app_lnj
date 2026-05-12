import 'dart:io';
import 'package:app_lnj/features/concert/presentation/bloc/concert_bloc.dart';
import 'package:app_lnj/shared/widgets/custom_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

class AddConcertScreen extends StatefulWidget {
  const AddConcertScreen({super.key});

  @override
  State<AddConcertScreen> createState() => _AddConcertScreenState();
}

class _AddConcertScreenState extends State<AddConcertScreen> {
  final _titleController = TextEditingController();
  final _dataController = TextEditingController();

  final _urlController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  File? _selectedImage;

  @override
  void dispose() {
    _titleController.dispose();
    _urlController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _selectedImage = File('assets/icons/lnj_icon1.png');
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
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.orange, width: 2),
                  ),
                  child: _selectedImage != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.file(_selectedImage!, fit: BoxFit.cover),
                        )
                      : const Icon(
                          Icons.add_a_photo,
                          color: Colors.orange,
                          size: 38,
                        ),
                ),
              ),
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

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _selectedImage = File(picked.path);
      });
    }
  }

  void _onSubmit() {
    print("_onSubmit");
    if (_formKey.currentState!.validate() && _selectedImage != null) {
      final title = _titleController.text;
      final data = _dataController.text;
      final url = _urlController.text;
      print("WORKED");
      final bloc = context.read<ConcertBloc>();

      bloc.add(ConcertAdd(title, data, url, _selectedImage!));
      context.pop(true);
      bloc.add(ConcertLoad());
    }
  }
}
