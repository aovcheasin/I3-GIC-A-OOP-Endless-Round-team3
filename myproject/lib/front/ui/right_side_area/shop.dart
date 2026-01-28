import 'package:flutter/material.dart';
import 'package:myproject/back/model/perk.dart';

class Shop extends StatefulWidget {
  final VoidCallback onNextRound;
  final VoidCallback onRecall;
  final bool Function(Perk) onBuy;
  final int totalMoney;
  final int perkCount;
  final int maxPerks;

  const Shop({
    super.key,
    required this.onNextRound,
    required this.onRecall,
    required this.onBuy,
    required this.totalMoney,
    required this.perkCount,
    required this.maxPerks,
  });

  @override
  State<Shop> createState() => _ShopState();
}

class _ShopState extends State<Shop> {
  late List<Perk> cheapPerks;
  late List<Perk> expensivePerks;

  @override
  void initState() {
    super.initState();
    _randomizePerks();
  }

  void _randomizePerks() {
    final all = List<Perk>.from(Perk.allPerks)..shuffle();
    final selected = all.take(8).toList();
    selected.sort((a, b) => a.price.compareTo(b.price));

    if (selected.length > 4) {
      cheapPerks = selected.sublist(0, 4);
      expensivePerks = selected.sublist(4);
    } else {
      cheapPerks = selected;
      expensivePerks = [];
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isFull = widget.perkCount >= widget.maxPerks;

    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only( top: 280,right: 200),
        width: 1100,
        height: 700,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 27, 28, 31),
          border: Border.all(color: Colors.red, width: 4),
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Text("shop", 
                    style: TextStyle(
                      fontFamily: 'balatro',
                      color: Colors.white, 
                      fontSize: 48, 
                      fontWeight: FontWeight.bold,
                    )
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text("\$${widget.totalMoney}",
                      style: const TextStyle(
                        fontFamily: 'balatro',
                        color: Colors.white, 
                        fontSize: 48, 
                        fontWeight: FontWeight.bold,
                      )
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: widget.onNextRound,
                      child: Container(
                        width: 300,
                        height: 250,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Center(
                          child: Text("Next Round", style: TextStyle(color: Colors.white, fontSize: 32, fontFamily: 'balatro')),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    GestureDetector(
                      onTap: () {
                        if (widget.totalMoney >= 2) {
                          widget.onRecall(); // Ensure this function in the parent doesn't navigate!
                          if (mounted) {
                            setState(() {
                              _randomizePerks(); // This refreshes the shop items
                            });
                          }
                        }
                      },
                      child: Container(
                        width: 300,
                        height: 250,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text("Recall", style: TextStyle(color: Colors.white, fontSize: 32, fontFamily: 'balatro')),
                            SizedBox(height: 10),
                            Text("\$2", style: TextStyle(color: Colors.yellow, fontSize: 32, fontFamily: 'balatro', fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 40),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        for (final perk in cheapPerks)
                          GestureDetector(
                            onTap: () {
                              if (isFull) return;
                              if (widget.totalMoney >= perk.price) {
                                if (widget.onBuy(perk)) {
                                  setState(() {
                                    cheapPerks.remove(perk);
                                  });
                                }
                              }
                            },
                            child: Opacity(
                              opacity: isFull ? 0.5 : 1.0,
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
                                      text: '${perk.name}\n',
                                      style: const TextStyle(
                                        fontFamily: 'balatro',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                        color: Colors.orange,
                                      ),
                                    ),
                                    TextSpan(
                                      text: perk.description,
                                      style: const TextStyle(
                                        fontFamily: 'balatro',
                                        fontSize: 14,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                                child: Container(
                                  margin: const EdgeInsets.only(right: 20),
                                  width: 150,
                                  height: 250,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 66, 66, 66),
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(color: Colors.orange, width: 3),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        perk.asset,
                                        height: 100,
                                        errorBuilder: (context, error, stackTrace) {
                                          return const SizedBox(
                                            height: 100,
                                            width: 100,
                                            child: Icon(Icons.broken_image, color: Colors.white, size: 50),
                                          );
                                        },
                                      ),
                                      const SizedBox(height: 10),
                                      Text(perk.name, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 24, fontFamily: 'balatro')),
                                      const SizedBox(height: 10),
                                      Text("\$${perk.price}", style: const TextStyle(color: Colors.yellow, fontSize: 28, fontFamily: 'balatro', fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        for (final perk in expensivePerks)
                          GestureDetector(
                            onTap: () {
                              if (isFull) return;
                              if (widget.totalMoney >= perk.price) {
                                if (widget.onBuy(perk)) {
                                  setState(() {
                                    expensivePerks.remove(perk);
                                  });
                                }
                              }
                            },
                            child: Opacity(
                              opacity: isFull ? 0.5 : 1.0,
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
                                      text: '${perk.name}\n',
                                      style: const TextStyle(
                                        fontFamily: 'balatro',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                        color: Colors.orange,
                                      ),
                                    ),
                                    TextSpan(
                                      text: perk.description,
                                      style: const TextStyle(
                                        fontFamily: 'balatro',
                                        fontSize: 14,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                                child: Container(
                                  margin: const EdgeInsets.only(right: 20),
                                  width: 150,
                                  height: 250,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(255, 66, 66, 66),
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(color: Colors.orange, width: 3),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        perk.asset,
                                        height: 100,
                                        errorBuilder: (context, error, stackTrace) {
                                          return const SizedBox(
                                            height: 100,
                                            width: 100,
                                            child: Icon(Icons.broken_image, color: Colors.white, size: 50),
                                          );
                                        },
                                      ),
                                      const SizedBox(height: 10),
                                      Text(perk.name, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 24, fontFamily: 'balatro')),
                                      const SizedBox(height: 10),
                                      Text("\$${perk.price}", style: const TextStyle(color: Colors.yellow, fontSize: 28, fontFamily: 'balatro', fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}