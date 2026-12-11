part of 'cardfolio_app.dart';

class _BrandHeader extends StatelessWidget {
  const _BrandHeader({this.onProfileTap});

  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const _CardfolioMark(size: 38),
        const SizedBox(width: 10),
        const Text(
          'cardfolio',
          style: TextStyle(
            color: _ink,
            fontSize: 18,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.6,
          ),
        ),
        const Spacer(),
        Material(
          color: Colors.white,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onProfileTap,
            child: const SizedBox(
              width: 40,
              height: 40,
              child: Center(
                child: Text(
                  'A',
                  style: TextStyle(
                    color: _green,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CardfolioMark extends StatelessWidget {
  const _CardfolioMark({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _green,
        borderRadius: BorderRadius.circular(size * 0.29),
      ),
      child: Center(
        child: Container(
          width: size * 0.5,
          height: size * 0.38,
          decoration: BoxDecoration(
            color: _lime,
            borderRadius: BorderRadius.circular(size * 0.08),
          ),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Container(
              width: size * 0.17,
              height: size * 0.17,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              margin: EdgeInsets.all(2),
            ),
          ),
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: 'Search people, roles, companies',
        hintStyle: const TextStyle(color: _muted, fontSize: 13),
        prefixIcon: const Icon(Icons.search_rounded, color: _muted, size: 21),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE8EBE5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _green),
        ),
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.contact,
    required this.isSaved,
    required this.onSave,
    required this.onTap,
  });

  final Contact contact;
  final bool isSaved;
  final VoidCallback onSave;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE8EBE5)),
          ),
          child: Row(
            children: [
              _InitialsAvatar(contact: contact, size: 48),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contact.name,
                      style: const TextStyle(
                        color: _ink,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      contact.role,
                      style: const TextStyle(color: _muted, fontSize: 12),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      contact.company,
                      style: const TextStyle(
                        color: _green,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                key: Key('favorite-${contact.id}'),
                tooltip: isSaved ? 'Remove saved card' : 'Save card',
                onPressed: onSave,
                icon: Icon(
                  isSaved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: isSaved ? _green : _muted,
                  size: 21,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InitialsAvatar extends StatelessWidget {
  const _InitialsAvatar({required this.contact, required this.size});

  final Contact contact;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: contact.color,
        borderRadius: BorderRadius.circular(size * 0.32),
      ),
      child: Center(
        child: Text(
          contact.initials,
          style: TextStyle(
            color: _ink,
            fontSize: size * 0.29,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.isSavedTab, required this.hasQuery});

  final bool isSavedTab;
  final bool hasQuery;

  @override
  Widget build(BuildContext context) {
    final title = hasQuery
        ? 'No cards found'
        : isSavedTab
        ? 'Nothing saved yet'
        : 'No cards to show';
    final description = hasQuery
        ? 'Try another name, company, or category.'
        : 'Save a card with the bookmark icon and it will be waiting here.';

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: const Color(0xFFE8EFEA),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(Icons.style_outlined, color: _green),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                color: _ink,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(color: _muted, fontSize: 13, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: _green, size: 19),
        const SizedBox(width: 12),
        Expanded(
          child: Text(label, style: const TextStyle(color: _ink, fontSize: 14)),
        ),
        Text(
          value,
          style: const TextStyle(
            color: _green,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: _green, size: 19),
        const SizedBox(width: 12),
        Text(text, style: const TextStyle(color: _ink, fontSize: 14)),
      ],
    );
  }
}

class _CardDesignOption extends StatelessWidget {
  const _CardDesignOption({
    super.key,
    required this.design,
    required this.selected,
    required this.onSelected,
  });

  final CardDesign design;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: Key('option-${design.id}'),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: selected ? _green : const Color(0xFFE7EAE5),
          width: selected ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BusinessCardFace(design: design, onTap: onSelected),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      design.name,
                      style: const TextStyle(
                        color: _ink,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      design.description,
                      style: const TextStyle(color: _muted, fontSize: 11),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              selected
                  ? Container(
                      key: Key('selected-design-${design.id}'),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.check_circle, color: _green, size: 17),
                          SizedBox(width: 5),
                          Text(
                            'Selected',
                            style: TextStyle(
                              color: _green,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    )
                  : TextButton(
                      key: Key('select-design-${design.id}'),
                      onPressed: onSelected,
                      style: TextButton.styleFrom(
                        foregroundColor: _green,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      child: const Text('Use this design'),
                    ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BusinessCardFace extends StatelessWidget {
  const _BusinessCardFace({required this.design, required this.onTap});

  final CardDesign design;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.72,
      child: Material(
        color: design.background,
        borderRadius: BorderRadius.circular(13),
        child: InkWell(
          key: Key('card-face-${design.id}'),
          borderRadius: BorderRadius.circular(13),
          onTap: onTap,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(13),
            child: Stack(
              children: [
                Positioned.fill(child: _CardArtwork(design: design)),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(
                              color: design.accent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 7),
                          Text(
                            design.brand,
                            style: TextStyle(
                              color: design.foreground.withValues(alpha: 0.8),
                              fontSize: 8,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.3,
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            Icons.north_east_rounded,
                            color: design.foreground.withValues(alpha: 0.75),
                            size: 15,
                          ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        design.fullName,
                        style: TextStyle(
                          color: design.foreground,
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        design.role,
                        style: TextStyle(
                          color: design.foreground.withValues(alpha: 0.78),
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        design.contact,
                        style: TextStyle(
                          color: design.foreground.withValues(alpha: 0.82),
                          fontSize: 9,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CardArtwork extends StatelessWidget {
  const _CardArtwork({required this.design});

  final CardDesign design;

  @override
  Widget build(BuildContext context) {
    if (design.artwork >= 8) {
      return CustomPaint(painter: _ExtendedCardArtworkPainter(design));
    }

    switch (design.artwork) {
      case 0:
        return Stack(
          children: [
            Positioned(
              right: -34,
              bottom: -70,
              child: Container(
                width: 170,
                height: 170,
                decoration: BoxDecoration(
                  color: design.accent.withValues(alpha: 0.24),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              right: 27,
              top: 0,
              bottom: 0,
              child: Container(
                width: 1,
                color: design.foreground.withValues(alpha: 0.1),
              ),
            ),
          ],
        );
      case 1:
        return Stack(
          children: [
            Positioned(
              right: -26,
              bottom: -75,
              child: Container(
                width: 190,
                height: 190,
                decoration: BoxDecoration(
                  color: design.accent.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              right: 24,
              top: 22,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: design.accent.withValues(alpha: 0.75),
                    width: 1.2,
                  ),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        );
      case 2:
        return Stack(
          children: [
            Positioned(
              right: -35,
              top: -60,
              child: Container(
                width: 170,
                height: 170,
                decoration: BoxDecoration(
                  color: design.accent.withValues(alpha: 0.24),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              right: 20,
              top: 0,
              bottom: 0,
              child: Container(
                width: 12,
                color: design.foreground.withValues(alpha: 0.08),
              ),
            ),
          ],
        );
      case 4:
        return Stack(
          children: [
            Positioned(
              right: -24,
              bottom: -82,
              child: Container(
                width: 190,
                height: 150,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: design.accent.withValues(alpha: 0.38),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ),
            Positioned(
              right: -2,
              bottom: -58,
              child: Container(
                width: 145,
                height: 105,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: design.accent.withValues(alpha: 0.55),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ),
            Positioned(
              right: 21,
              top: 0,
              bottom: 0,
              child: Container(
                width: 2,
                color: design.foreground.withValues(alpha: 0.1),
              ),
            ),
          ],
        );
      case 5:
        return Stack(
          children: [
            Positioned(
              right: 26,
              top: 20,
              bottom: 20,
              child: Container(
                width: 1,
                color: design.foreground.withValues(alpha: 0.18),
              ),
            ),
            Positioned(
              right: 42,
              top: 24,
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: design.accent.withValues(alpha: 0.8),
                    width: 2,
                  ),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              right: -18,
              bottom: -60,
              child: Transform.rotate(
                angle: -0.5,
                child: Container(
                  width: 25,
                  height: 160,
                  color: design.accent.withValues(alpha: 0.17),
                ),
              ),
            ),
          ],
        );
      case 6:
        return Stack(
          children: [
            Positioned(
              right: -36,
              bottom: -92,
              child: Container(
                width: 205,
                height: 205,
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      design.accent.withValues(alpha: 0.6),
                      design.accent.withValues(alpha: 0),
                    ],
                  ),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              right: 38,
              top: 20,
              child: Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: design.foreground.withValues(alpha: 0.24),
                    width: 1.5,
                  ),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              right: 63,
              top: 45,
              child: Container(
                width: 5,
                height: 5,
                decoration: BoxDecoration(
                  color: design.accent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ],
        );
      case 7:
        return Stack(
          children: [
            Positioned(
              right: 6,
              top: -25,
              child: Transform.rotate(
                angle: -0.55,
                child: Container(
                  width: 35,
                  height: 145,
                  decoration: BoxDecoration(
                    color: design.accent.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 42,
              top: 10,
              child: Transform.rotate(
                angle: 0.55,
                child: Container(
                  width: 28,
                  height: 118,
                  decoration: BoxDecoration(
                    color: design.accent.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 29,
              top: 27,
              bottom: 20,
              child: Container(
                width: 2,
                color: design.foreground.withValues(alpha: 0.28),
              ),
            ),
          ],
        );
      default:
        return Stack(
          children: [
            Positioned(
              top: -42,
              right: 18,
              child: Transform.rotate(
                angle: 0.42,
                child: Container(
                  width: 44,
                  height: 220,
                  color: design.accent.withValues(alpha: 0.17),
                ),
              ),
            ),
            Positioned(
              top: -30,
              right: 78,
              child: Transform.rotate(
                angle: 0.42,
                child: Container(
                  width: 2,
                  height: 180,
                  color: design.foreground.withValues(alpha: 0.26),
                ),
              ),
            ),
          ],
        );
    }
  }
}

class _ExtendedCardArtworkPainter extends CustomPainter {
  const _ExtendedCardArtworkPainter(this.design);

  final CardDesign design;

  @override
  void paint(Canvas canvas, Size size) {
    final artworkIndex = design.artwork - 8;
    final pattern = artworkIndex % 5;
    final variation = artworkIndex ~/ 5;
    final center = Offset(
      size.width * (0.73 - variation * 0.035),
      size.height * (0.5 + (variation % 2) * 0.08),
    );
    final accentPaint = Paint()..color = design.accent.withValues(alpha: 0.32);
    final linePaint = Paint()
      ..color = design.foreground.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    switch (pattern) {
      case 0:
        for (var ring = 0; ring < 4; ring++) {
          canvas.drawCircle(
            center,
            15 + ring * (12 + variation * 2),
            linePaint
              ..color = design.accent.withValues(alpha: 0.58 - ring * 0.1),
          );
        }
        canvas.drawCircle(center, 7, accentPaint);
      case 1:
        for (var band = 0; band < 5; band++) {
          final left = size.width * 0.52 + band * 23;
          final path = Path()
            ..moveTo(left, 0)
            ..lineTo(left + 18, 0)
            ..lineTo(left - 30, size.height)
            ..lineTo(left - 48, size.height)
            ..close();
          canvas.drawPath(
            path,
            accentPaint
              ..color = design.accent.withValues(
                alpha: band.isEven ? 0.2 : 0.1,
              ),
          );
        }
      case 2:
        final cell = 12.0 + variation * 2;
        for (var row = 0; row < 6; row++) {
          for (var column = 0; column < 5; column++) {
            if ((row + column + variation).isEven) {
              canvas.drawRect(
                Rect.fromLTWH(
                  size.width * 0.58 + column * cell,
                  size.height * 0.12 + row * cell,
                  cell * 0.58,
                  cell * 0.58,
                ),
                accentPaint,
              );
            }
          }
        }
        canvas.drawLine(
          Offset(size.width * 0.56, size.height * 0.12),
          Offset(size.width * 0.56, size.height * 0.88),
          linePaint,
        );
      case 3:
        for (var wave = 0; wave < 4; wave++) {
          final path = Path()
            ..moveTo(size.width * 0.48, size.height * (0.3 + wave * 0.15))
            ..cubicTo(
              size.width * 0.65,
              size.height * (0.02 + wave * 0.15),
              size.width * 0.72,
              size.height * (0.65 + wave * 0.06),
              size.width * 1.08,
              size.height * (0.34 + wave * 0.15),
            );
          canvas.drawPath(
            path,
            linePaint
              ..color = design.accent.withValues(alpha: 0.38 - wave * 0.06)
              ..strokeWidth = 1.5 + variation * 0.3,
          );
        }
      default:
        for (var side = 0; side < 3; side++) {
          final radius = 20.0 + side * (17 + variation * 2);
          final path = Path();
          for (var point = 0; point < 6; point++) {
            final angle = (point * 60 - 30) * 3.141592653589793 / 180;
            final offset = Offset(
              center.dx + radius * math.cos(angle),
              center.dy + radius * math.sin(angle),
            );
            if (point == 0) {
              path.moveTo(offset.dx, offset.dy);
            } else {
              path.lineTo(offset.dx, offset.dy);
            }
          }
          path.close();
          canvas.drawPath(
            path,
            linePaint
              ..color = design.accent.withValues(alpha: 0.5 - side * 0.12),
          );
        }
    }
  }

  @override
  bool shouldRepaint(_ExtendedCardArtworkPainter oldDelegate) {
    return oldDelegate.design != design;
  }
}
