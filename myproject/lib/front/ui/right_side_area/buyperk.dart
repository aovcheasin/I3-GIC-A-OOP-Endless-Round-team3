import 'package:flutter/material.dart';
import 'package:myproject/back/model/perk.dart';
import 'package:myproject/back/sevice/audio_manager.dart';
import 'package:myproject/front/style/animated_stream_bounce.dart';

class Perkbuytactive extends StatefulWidget {
  final List<Perk> perks;
  final Stream<Perk> perkStream;
  final Function(Perk)? onSell;
  final bool isShopOpen;

  const Perkbuytactive({super.key, required this.perks, required this.perkStream, this.onSell, this.isShopOpen = true});

  @override
  State<Perkbuytactive> createState() => _PerkbuytactiveState();
}

class _PerkbuytactiveState extends State<Perkbuytactive> {
  late List<Perk> _localPerks;

  @override
  void initState() {
    super.initState();
    _localPerks = List.from(widget.perks);
  }

  @override
  void didUpdateWidget(Perkbuytactive oldWidget) {
    super.didUpdateWidget(oldWidget);
    _localPerks = List.from(widget.perks);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: List.generate(6, (index) {
          if (index < _localPerks.length) {
            final perk = _localPerks[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: PerkItem(
                key: ObjectKey(perk),
                perk: perk,
                stream: widget.perkStream,
                isShopOpen: widget.isShopOpen,
                onSell: (p) {
                  setState(() {
                    _localPerks.remove(p);
                  });
                  widget.onSell?.call(p);
                },
              ),
            );
          } else {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Container(
                width: 100,
                height: 160,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.1),
                    width: 2,
                  ),
                ),
              ),
            );
          }
        }),
      ),
    );
  }
}

class PerkItem extends StatefulWidget {
  final Perk perk;
  final Stream<Perk> stream;
  final Function(Perk)? onSell;
  final bool isShopOpen;

  const PerkItem({super.key, required this.perk, required this.stream, this.onSell, required this.isShopOpen});

  @override
  State<PerkItem> createState() => _PerkItemState();
}

class _PerkItemState extends State<PerkItem> {
  bool _showSell = false;

  @override
  void didUpdateWidget(PerkItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    // If the shop closes, hide the sell button if it's currently shown
    if (!widget.isShopOpen && _showSell) {
      setState(() {
        _showSell = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (widget.isShopOpen) {
          setState(() {
            _showSell = !_showSell;
          });
        }
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedStreamBounce<Perk>(
            stream: widget.stream,
            matchValue: widget.perk,
            child: Tooltip(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF1B1C1F),
                border: Border.all(color: Colors.red, width: 3),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    blurRadius: 4,
                    offset: const Offset(2, 2),
                  ),
                ],
              ),
              richMessage: TextSpan(
                children: [
                  TextSpan(
                    text: '${widget.perk.name}\n',
                    style: const TextStyle(
                      fontFamily: 'balatro',
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.orange,
                    ),
                  ),
                  TextSpan(
                    text: widget.perk.description,
                    style: const TextStyle(
                      fontFamily: 'balatro',
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              child: Image.asset(
                widget.perk.asset,
                width: 100,
                height: 160,
                fit: BoxFit.fill,
                errorBuilder: (context, error, stackTrace) {
                  return Container(width: 100, height: 160, color: Colors.grey.withOpacity(0.5));
                },
              ),
            ),
          ),
          if (_showSell)
            Positioned(
              child: GestureDetector(
                onTap: () {
                  AudioManager.coin();
                  widget.onSell?.call(widget.perk);
                  if (mounted) {
                    setState(() => _showSell = false);
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Text(
                    'Sale \$5',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'balatro'),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}