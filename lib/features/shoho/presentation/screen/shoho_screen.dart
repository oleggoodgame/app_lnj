import 'package:app_lnj/features/shoho/domain/enum/message_enum.dart';
import 'package:app_lnj/features/shoho/presentation/bloc/shosho_bloc.dart';
import 'package:app_lnj/shared/widgets/text_onTap_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ShohoScreen extends StatefulWidget {
  const ShohoScreen({super.key});

  @override
  State<ShohoScreen> createState() => _ShohoScreenState();
}

class _ShohoScreenState extends State<ShohoScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShoshoBloc, ShoshoState>(
      listener: (BuildContext context, state) {
        if (state is ShoShoError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        if (state is ShoShoLoading) {
          return CircularProgressIndicator();
        }
        return Scaffold(
          appBar: AppBar(),
          body: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextOntapWidget(
                  data: "Додати фотографії на місяць",
                  onTap: () {
                    context.push('/shosho/add_photo');
                  },
                ),
                TextOntapWidget(
                  data: "Напиши хто ти, маєш всі шанси в нас щось виграти",
                  onTap: () {
                    context.push(
                      '/shosho/multishosho',
                      extra: MessageEnum.SendMessageWhoAreYou,
                    );
                  },
                ),
                TextOntapWidget(
                  data: "Написати дівчачу історію",
                  onTap: () {
                    context.push(
                      '/shosho/multishosho',
                      extra: MessageEnum.SendMessageWomanOvulation,
                    );
                  },
                ),
                TextOntapWidget(
                  data: "Подай нам ідею, і получиш шошо",
                  onTap: () {
                    context.push(
                      '/shosho/multishosho',
                      extra: MessageEnum.SendMessageIdea,
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
