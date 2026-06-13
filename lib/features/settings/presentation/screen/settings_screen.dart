import 'package:app_lnj/features/settings/domain/entity/social_item.dart';
import 'package:app_lnj/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:app_lnj/features/settings/presentation/widget/card_settings_widget.dart';
import 'package:app_lnj/features/settings/presentation/widget/socail_settings_widget.dart';
import 'package:app_lnj/shared/style/text_styles.dart';
import 'package:app_lnj/shared/widgets/black_button_widget.dart';
import 'package:app_lnj/shared/widgets/custom_text_field_widget.dart';
import 'package:app_lnj/shared/widgets/snackbar_custom_information_widget.dart';
import 'package:app_lnj/shared/widgets/snackbar_error_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isLoading = false;
  final TextEditingController _promoController = TextEditingController();
  final socialItems = [
    SocialItem(
      color: Colors.red,
      icon: FontAwesomeIcons.youtube,
      url: "https://youtube.com",
    ),
    SocialItem(
      color: Colors.pink,
      icon: FontAwesomeIcons.instagram,
      url: "https://instagram.com",
    ),
    SocialItem(
      color: Colors.blue,
      icon: FontAwesomeIcons.telegram,
      url: "https://t.me/",
    ),
    SocialItem(
      color: Colors.black,
      icon: FontAwesomeIcons.tiktok,
      url: "https://tiktok.com",
    ),
    SocialItem(
      color: Colors.purple,
      icon: FontAwesomeIcons.twitch,
      url: "https://twitch.tv",
    ),
    SocialItem(
      color: Colors.orange,
      icon: FontAwesomeIcons.envelope,
      url: "mailto:oleggludyn09@gmail.com",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SettingsBloc, SettingsState>(
      listener: (context, state) {
        if (state is SettingsSuccesful) {
          SnackbarCustomInformationWidget.build(
            'Виконано',
            Icons.check,
            Colors.green,
          );
        } else if (state is SettingsError) {
          CustomErrorSnackBar.build(state.message);
        }
      },
      builder: (context, state) {
        if (state is SettingsLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        return _isLoading
            ? CircularProgressIndicator()
            : ListView(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10.0),
                          child: CustomTextField(
                            hint: 'Promocod',
                            controller: _promoController,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10.0),
                          child: BlackButtonWidget(
                            text: 'ADD',
                            onPressed: () {
                              if (_promoController.text.isNotEmpty) {
                                context.read<SettingsBloc>().add(
                                  SettingsUsePromocodEvent(
                                    _promoController.text,
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackbarCustomInformationWidget.build(
                                    'Текст пустий',
                                    Icons.dangerous_outlined,
                                    Colors.red,
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  SettingsCardWidget(
                    title: 'Favorites',
                    icon: Icons.favorite_border,
                    onTap: () {
                      context.push('/favorite');
                    },
                  ),
                  SettingsCardWidget(
                    title: 'My orders',
                    icon: Icons.my_library_books_outlined,
                    onTap: () {
                      context.push('/orders');
                    },
                  ),

                  SettingsCardWidget(
                    title: 'Say about bag or feature ',
                    icon: Icons.comment,
                    onTap: () async {
                      context.read<SettingsBloc>().add(
                        OpenLinkEvent('item.url'),
                      ); //
                    },
                  ),
                  SettingsCardWidget(
                    title: 'Sign out',
                    icon: Icons.output_outlined,
                    onTap: () {
                      context.read<SettingsBloc>().add(
                        SettingsSignOutEvent(),
                      );
                    },
                  ),
                  SettingsCardWidget(
                    title: 'Delete Account',
                    icon: Icons.delete,
                    onTap: () {
                      context.read<SettingsBloc>().add(
                        SettingsDeleteAccountEvent(),
                      );
                    },
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Соц. мережі", style: textStyleBold),

                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: socialItems.map((item) {
                          return SocailSettingsWidget(
                            item.color,
                            item.icon,
                            onTap: () {
                              context.read<SettingsBloc>().add(
                                OpenLinkEvent(item.url),
                              );
                            },
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ],
              );
      },
    );
  }
}
