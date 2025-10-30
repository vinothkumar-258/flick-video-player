import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// GestureDetector that calls [flickDisplayManager.handleVideoTap] onTap of opaque area/child.
class FlickShowControlsActionWeb extends StatelessWidget {
  const FlickShowControlsActionWeb(
      {super.key,
      this.child,
      this.behavior = HitTestBehavior.opaque,
      this.handleVideoTap});

  final Widget? child;
  final HitTestBehavior behavior;

  /// Function called onTap of the opaque area/child.
  ///
  /// Default action -
  /// ``` dart
  ///    displayManager.handleVideoTap();
  /// ```
  final Function? handleVideoTap;

  @override
  Widget build(BuildContext context) {
    FlickDisplayManager displayManager =
        Provider.of<FlickDisplayManager>(context);
    return GestureDetector(
      onTap: () {
        displayManager.handleShowPlayerControls();
      },
      child: MouseRegion(
        key: key,
        child: child,
        onEnter: (_) {
          displayManager.handleShowPlayerControls();
        },
        onHover: (_) {
          displayManager.handleShowPlayerControls();
        },
      ),
    );
  }
}
