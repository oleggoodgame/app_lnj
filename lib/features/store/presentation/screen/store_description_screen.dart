import 'package:app_lnj/features/store/domain/entity/store_entity.dart';
import 'package:app_lnj/features/store/presentation/widgets/basket_widget.dart';
import 'package:app_lnj/features/store/presentation/widgets/info_widget.dart';
import 'package:app_lnj/shared/style/text_styles.dart';
import 'package:app_lnj/shared/widgets/custom_text_field_widget.dart';
import 'package:flutter/material.dart';

class StoreDescriptionScreen extends StatefulWidget {
  const StoreDescriptionScreen({required this.store, super.key});
  final StoreEntity store;
  @override
  State<StoreDescriptionScreen> createState() => _StoreDescriptionScreenState();
}

class _StoreDescriptionScreenState extends State<StoreDescriptionScreen> {
  final _discountController = TextEditingController();
  @override
  void initState() {
    super.initState();
  }

  final int cout = 0;
  @override
  Widget build(BuildContext context) {
    final store = widget.store;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.network(
            store.photoUrl,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        const SizedBox(height: 16),

        Text(store.name, style: textStyleBold, textAlign: TextAlign.center),

        const SizedBox(height: 10),

        Text("Price: ${store.price}", style: textStyleLower),

        const SizedBox(height: 10),
        Text(store.description, style: textStyleLower),

        const SizedBox(height: 10),

        Text(
          store.available ? "В НАЯВНОСТІ" : "НА ЖАЛЬ НЕМА",
          style: textStyleLower.copyWith(
            color: store.available ? Colors.green : Colors.red,
          ),
        ),

        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey.shade900,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              InfoWidget(
                Icons.inventory_2,
                "Відправка протягом 5 робочих днів",
              ),
              InfoWidget(
                Icons.swap_horiz,
                "Безкоштовне повернення протягом 14 днів",
              ),
              InfoWidget(
                Icons.local_shipping,
                "Безкоштовна доставка на худі, футболки та печатки",
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        Row(
          children: [
            Expanded(
              flex: 1,
              child: CustomTextField(
                hint: "Count",
                controller: _discountController,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: BacketWidget(onPressed: () {}, text: "Кошик"),
            ),
          ],
        ),
      ],
    );
  }
}
