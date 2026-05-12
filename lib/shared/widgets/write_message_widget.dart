import 'package:app_lnj/shared/widgets/black_button_widget.dart';
import 'package:app_lnj/shared/widgets/custom_text_field_widget.dart';
import 'package:flutter/material.dart';
class WriteMessageWidget extends StatefulWidget {
  const WriteMessageWidget({
    required this.onPressed,
    required this.textEditingController,
    super.key,
  });

  final void Function() onPressed;
  final TextEditingController textEditingController; // 👈 final

  @override
  State<WriteMessageWidget> createState() => _WriteMessageWidgetState();
}

class _WriteMessageWidgetState extends State<WriteMessageWidget> {
  @override
  Widget build(BuildContext context) {
    final _textField = widget.textEditingController;

    return Center(
      child: Column(
        children: [
          CustomTextField(
            hint: "Напиши повідомлення",
            controller: _textField,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Пусте поле";
              }
              return null;
            },
          ),
          BlackButtonWidget(
            text: "Відправити",
            onPressed: widget.onPressed,
          ),
        ],
      ),
    );
  }
}
