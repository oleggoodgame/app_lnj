import 'package:app_lnj/features/concert/domain/entity/concert_entity.dart';
import 'package:app_lnj/shared/widgets/circle_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ConcertWidget extends StatefulWidget {
  const ConcertWidget({super.key, required this.concert});
  final ConcertEntity concert;

  @override
  State<ConcertWidget> createState() => _ConcertWidgetState();
}

class _ConcertWidgetState extends State<ConcertWidget> {
  bool fifi = false;
  final List<Widget> widgets = [
    CircleButtonWidget(
      color: Colors.redAccent.shade200,
      icon: Icons.favorite_border,
      onPressed: () {},
    ),

    CircleButtonWidget(
      color: Colors.red.shade900,
      icon: Icons.delete,
      onPressed: () {},
    ),

    CircleButtonWidget(
      color: Colors.yellow,
      icon: Icons.edit,
      onPressed: () {},
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final uri = Uri(scheme: 'mailto', path: widget.concert.url);

        if (!await canLaunchUrl(uri)) return;

        await launchUrl(uri, mode: LaunchMode.inAppWebView);
      },
      onHorizontalDragEnd: (details) {
        if (details.velocity.pixelsPerSecond.dx > 0) {
          setState(() {
            fifi = false;
          });
          print("Swipe right");
        } else {
          setState(() {
            fifi = true;
          });

          print("Swipe left");
        }
      },
      child: Stack(
        alignment: Alignment.centerRight,

        children: [
          if (fifi)
            SizedBox(
              width: 240,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: widgets,
              ),
            ),

          AnimatedContainer(
            duration: Duration(milliseconds: 300),
            transform: Matrix4.translationValues(
              fifi ? -(widgets.length.toDouble() * 80) : 0,
              0,
              0,
            ),

            child: Container(
              height: 200,
              width: 400,
              decoration: BoxDecoration(
                color: Colors.grey[900],
                border: BoxBorder.all(color: Colors.amberAccent),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: ClipRRect(
                      borderRadius: BorderRadius.horizontal(
                        left: Radius.circular(20),
                      ),
                      // child: Image.asset(
                      //   "assets/icons/lnj_icon1.png",
                      //   fit: BoxFit.cover,
                      //   height: double.infinity,
                      // ),
                      child: Image.network(widget.concert.photoUrl),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Align(
                      alignment: AlignmentGeometry.topCenter,
                      child: Padding(
                        padding: EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Text(
                              widget.concert.title,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.amber,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              widget.concert.data,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.amber,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
