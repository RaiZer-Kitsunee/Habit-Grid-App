import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class TopBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment
              .spaceBetween,
      children: [
        // level circle
        Container(
          height: 75,
          width: 75,
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius:
                BorderRadius.circular(
                  100,
                ),
          ),
        ),

        // level bar
        Container(
          height: 75,
          width: 120,
          color: Colors.blue,
        ),

        // buttons
        Row(
          mainAxisAlignment:
              MainAxisAlignment
                  .spaceBetween,
          children: [
            // setting button
            Container(
              padding: EdgeInsets.all(
                10,
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.black,
                ),
                borderRadius:
                    BorderRadius.circular(
                      10,
                    ),
              ),
              child: Icon(
                Icons.settings,
              ),
            ),

            // add button
            Container(
              padding: EdgeInsets.all(
                12,
              ),
              decoration: BoxDecoration(
                color:
                    Colors.lightGreen,
                borderRadius:
                    BorderRadius.circular(
                      10,
                    ),
              ),
              child: Icon(Icons.add),
            ),
          ],
        ),
      ],
    );
  }
}
