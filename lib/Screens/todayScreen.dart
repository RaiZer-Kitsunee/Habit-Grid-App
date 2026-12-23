import 'package:eccence/Widgets/topBar.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class TodayScreen
    extends StatefulWidget {
  const new({super.key});

  @override
  State<TodayScreen> createState() =>
      _TodayScreenState();
}

class _TodayScreenState
    extends State<TodayScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            // bar
            TopBar(),

            // list
            Row(
              children: [
                Container(
                  padding:
                      EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius:
                        BorderRadius.circular(
                          12,
                        ),
                  ),
                  child: Text('All'),
                ),
                Container()
              ],
            ),
          ],
        ),
      ),
    );
  }
}
