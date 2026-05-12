import 'package:app_lnj/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:app_lnj/shared/entities/account_entities.dart';
import 'package:app_lnj/shared/widgets/custom_text_field_widget.dart';
import 'package:app_lnj/shared/widgets/green_button_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _surnameController;
  late TextEditingController _displayNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;
  Account? _account;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController();
    _surnameController = TextEditingController();
    _displayNameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();
    _addressController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _surnameController.dispose();
    _displayNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Colors.black,
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ProfileError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }

          if (state is ProfileLoaded) {
            _account = state.account;

            _nameController.text = _account!.name;
            _surnameController.text = _account!.surname;
            _displayNameController.text = _account!.displayedName;
            _emailController.text = _account!.email;
            _addressController.text = _account!.address;
          }
        },
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    CustomTextField(hint: 'Name', controller: _nameController),
                    const SizedBox(height: 12),

                    CustomTextField(
                      hint: 'Surname',
                      controller: _surnameController,
                    ),
                    const SizedBox(height: 12),

                    CustomTextField(
                      hint: 'Displayed name',
                      controller: _displayNameController,
                    ),
                    const SizedBox(height: 12),

                    CustomTextField(
                      hint: 'Email',
                      controller: _emailController,
                      readOnly: true,
                    ),
                    const SizedBox(height: 12),

                    CustomTextField(
                      hint: 'Phone number',
                      controller: _phoneController,
                    ),
                    const SizedBox(height: 12),

                    CustomTextField(
                      hint: 'Address',
                      controller: _addressController,
                    ),
                    const SizedBox(height: 24),

                    GreenButtonWidget(
                      text: "SAVE",
                      onPressed: () {
                        _saveProfile();
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _saveProfile() {
    if (!_formKey.currentState!.validate() || _account == null) return;

    final updatedAccount = _account!.copyWith(
      name: _nameController.text,
      surname: _surnameController.text,
      displayedName: _displayNameController.text,
      address: _addressController.text,
    );

    final user = FirebaseAuth.instance.currentUser!;

    context.read<ProfileBloc>().add(
      UpdateProfile(user: user, account: updatedAccount),
    );
  }
}
