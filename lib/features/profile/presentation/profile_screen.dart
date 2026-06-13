import 'package:app_lnj/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:app_lnj/features/profile/presentation/riverpod/profile_riverpod.dart';
import 'package:app_lnj/shared/entities/account_entities.dart';
import 'package:app_lnj/shared/widgets/custom_text_field_widget.dart';
import 'package:app_lnj/shared/widgets/green_button_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _surnameController;
  late TextEditingController _displayNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;
  late TextEditingController _adminController;
  late TextEditingController _userController;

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
    _adminController = TextEditingController();
    _userController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _surnameController.dispose();
    _displayNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _adminController.dispose();
    _userController.dispose();
    super.dispose();
  }

  String? _required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Поле не може бути пустим';
    }
    return null;
  }

  String? _minLen(String? value, int len) {
    if (value == null || value.trim().length < len) {
      return 'Мінімум $len символів';
    }
    return null;
  }

  String? _emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email не може бути пустим';
    }
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) {
      return 'Невірний формат email';
    }
    return null;
  }

  String? _phoneValidator(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final phoneRegex = RegExp(r'^[0-9+\-\s]{7,15}$');
    if (!phoneRegex.hasMatch(value)) {
      return 'Невірний номер телефону';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final account = ref.watch(profileRiverpodProvider).value;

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
                    CustomTextField(
                      hint: 'Name',
                      controller: _nameController,
                      validator: (v) => _required(v),
                    ),
                    const SizedBox(height: 12),

                    CustomTextField(
                      hint: 'Surname',
                      controller: _surnameController,
                      validator: (v) => _required(v),
                    ),
                    const SizedBox(height: 12),

                    CustomTextField(
                      hint: 'Displayed name',
                      controller: _displayNameController,
                      // validator: (v) => _minLen(v, 3),
                    ),
                    const SizedBox(height: 12),

                    CustomTextField(
                      hint: 'Email',
                      controller: _emailController,
                      readOnly: true,
                      // validator: (v) => _emailValidator(v),
                    ),
                    const SizedBox(height: 12),

                    CustomTextField(
                      hint: 'Phone number',
                      controller: _phoneController,
                      validator: (v) => _phoneValidator(v),
                    ),
                    const SizedBox(height: 12),

                    CustomTextField(
                      hint: 'Address',
                      controller: _addressController,
                      // validator: (v) => _minLen(v, 5),
                    ),
                    const SizedBox(height: 24),

                    GreenButtonWidget(text: "SAVE", onPressed: _saveProfile),

                    if (account?.isAdmin ?? false) ...[
                      const SizedBox(height: 24),

                      CustomTextField(
                        hint: 'Add admin',
                        controller: _adminController,
                        validator: (v) => _required(v),
                      ),

                      const SizedBox(height: 24),

                      GreenButtonWidget(
                        text: "Add",
                        onPressed: () {
                          context.read<ProfileBloc>().add(
                            AddAdmin(email: _adminController.text),
                          );
                        },
                      ),

                      const SizedBox(height: 38),

                      CustomTextField(
                        hint: 'Change to user',
                        controller: _userController,
                        validator: (v) => _required(v),
                      ),

                      const SizedBox(height: 24),

                      GreenButtonWidget(
                        text: "Change",
                        onPressed: () {
                          context.read<ProfileBloc>().add(
                            ChangeUser(email: _userController.text),
                          );
                        },
                      ),
                    ],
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
