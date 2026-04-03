import 'package:flutter/material.dart';

class VoiceSearchBar extends StatelessWidget {
  const VoiceSearchBar({
    super.key,
    required this.onMicPressed,
  });

  final VoidCallback onMicPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: TextField(
        readOnly: false,
        decoration: InputDecoration(
          hintText: 'Search "Cherry Tomato Pasta"',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: IconButton(
            onPressed: onMicPressed,
            icon: const Icon(Icons.mic),
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
