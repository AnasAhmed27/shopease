import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

class SelectPhotoSheet extends StatelessWidget {
  VoidCallback fromGallery;
  VoidCallback fromCamera;

  SelectPhotoSheet({
    super.key,
    required this.fromCamera,
    required this.fromGallery
  });

  @override
  Widget build(BuildContext context) {
    return Column(
       mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          onTap: fromGallery,
          leading: const Icon(FluentIcons.image_16_regular),
          title: const Text("Choose from gallery"),
        ),
    
        ListTile(
          onTap: fromCamera,
          leading: const Icon(FluentIcons.camera_16_regular),
          title: const Text("Take picture"),
        ),
      ],
    );
  }
}