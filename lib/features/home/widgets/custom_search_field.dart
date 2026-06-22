import 'package:flutter/material.dart';

import '../../../core/widgets/custom_padding.dart';

class CustomSearchField extends StatelessWidget {
  const CustomSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPadding(
      vertical: 0,
      child: TextField(
        maxLines: 1,
        decoration: InputDecoration(
          hintText: "Find cafes, events, or people...",
          prefixIcon: const Icon(Icons.search),
          suffixIcon: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.file_download_rounded),
          ),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 0,
            horizontal: 16,
          ),
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(30)),
          ),
        ),
      ),
    );
  }
}
