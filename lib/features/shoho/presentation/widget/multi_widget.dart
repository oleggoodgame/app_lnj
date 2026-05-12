import 'package:app_lnj/features/shoho/domain/enum/message_enum.dart';
import 'package:app_lnj/features/shoho/presentation/bloc/shosho_bloc.dart';
import 'package:app_lnj/shared/widgets/write_message_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MultiMassageWidget extends StatefulWidget {
  const MultiMassageWidget({
    required this.messageEnum,
    required this.title,
    super.key,
  });
  final String title;
  final MessageEnum messageEnum;

  @override
  State<MultiMassageWidget> createState() => _MultiMassageWidgetState();
}

class _MultiMassageWidgetState extends State<MultiMassageWidget> {
  final TextEditingController textEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(widget.title),
          WriteMessageWidget(
            textEditingController: textEditingController,
            onPressed: () {
              sendMessage();
              context.pop();
            },
          ),
        ],
      ),
    );
  }

  void sendMessage() {
    switch (widget.messageEnum) {
      case MessageEnum.SendMessageIdea:
        {
          context.read<ShoshoBloc>().add(
            SendMessageIdeaEvent(message: textEditingController.text),
          );
          break;
        }
      case MessageEnum.SendMessageWhoAreYou:
        {
          context.read<ShoshoBloc>().add(
            SendMessageWhoAreYou(message: textEditingController.text),
          );
          break;
        }
      case MessageEnum.SendMessageWomanOvulation:
        {
          context.read<ShoshoBloc>().add(
            SendMessageWomanOvulation(message: textEditingController.text),
          );
          break;
        }
    }
  }
}
