import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../main.dart';

class ColaspeItem extends StatefulWidget {
  const ColaspeItem({
    super.key,
    required this.icon,
    required this.label,
    required this.selectedIndex,
    required this.textStyle,
  });

  final IconData icon;
  final String label;
  final bool selectedIndex;
  final TextStyle textStyle;

  @override
  State<ColaspeItem> createState() => _ColaspeItemState();
}

class _ColaspeItemState extends State<ColaspeItem> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: widget.selectedIndex
              ? const LinearGradient(
                  colors: [Color(0xFFD83B63), Color(0xFF7C3AED)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: widget.selectedIndex
              ? null
              : (isHovered ? Colors.white.withOpacity(0.05) : Colors.transparent),
          boxShadow: widget.selectedIndex
              ? [
                  BoxShadow(
                    color: const Color(0xFFD83B63).withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ]
              : [],
        ),
        child: Row(
          children: [
            Icon(
              widget.icon,
              color: widget.selectedIndex
                  ? Colors.white
                  : (isHovered ? Colors.white : const Color(0xFFA1A1AA)),
              size: width < 900 ? 18 : width * 0.01,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                widget.label,
                softWrap: false,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(
                  color: widget.selectedIndex
                      ? Colors.white
                      : (isHovered ? Colors.white : const Color(0xFFA1A1AA)),
                  fontSize: 14,
                  fontWeight:
                      widget.selectedIndex ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
