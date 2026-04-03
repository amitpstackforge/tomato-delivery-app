import 'package:flutter/material.dart';

class VoiceSearchBar extends StatelessWidget {
  const VoiceSearchBar({
    super.key,
    required this.onMicPressed,
  });

  final VoidCallback onMicPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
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
