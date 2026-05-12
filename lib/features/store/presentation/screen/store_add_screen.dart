import 'dart:io';

import 'package:app_lnj/features/store/presentation/bloc/store_bloc.dart';
import 'package:app_lnj/shared/widgets/custom_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

class AddStoreScreen extends StatefulWidget {
  const AddStoreScreen({super.key});

  @override
  State<AddStoreScreen> createState() => _AddStoreScreenState();
}

// final String name;
//   final int price;
//   final bool available;
//   final int? discount;
//   final String description;
//   final String photoUrl;
class _AddStoreScreenState extends State<AddStoreScreen> {
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _discountController = TextEditingController();
  final _descriptionController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  File? _selectedImage;

  @override
  void dispose() {
    _nameController.dispose();
    _discountController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();

    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _selectedImage = File('assets/icons/lnj_icon1.png');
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
          return Center(child: CircularProgressIndicator());
        }
        return Form(
          key: _formKey,
          child: Column(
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
              CustomTextField(hint: 'Name', controller: _nameController),
              CustomTextField(hint: 'Price', controller: _priceController),
              CustomTextField(
                hint: 'Discount',
                controller: _discountController,
              ),
              CustomTextField(
                hint: 'Description',
                controller: _descriptionController,
              ),

            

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
    if (_formKey.currentState!.validate() && _selectedImage != null) {
      final name = _nameController.text;
      final description = _descriptionController.text;
      final price = _priceController.text;
      final discount = _discountController.text;

      final bloc = context.read<StoreBloc>();
      bloc.add(
        StoreAdd(
          name: name,
          price: int.tryParse(price.toString())!,
          available: true,
          description: description,
          photoUrl: _selectedImage!,
          discount: discount.isEmpty ? null : int.tryParse(discount),
        ),
      );
      context.pop();
      bloc.add(StoreLoad());
    }
  }
}
